From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildNodePackage: add shell hook for development
Date: Wed, 18 Jun 2014 11:24:35 +0000
Message-ID: <3003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3003
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a simple shell hook for nodejs packages.

**For nodejs packages in `nixpkgs`**:

You can simply run: `nix-shell '<nixpkgs>' -A nodePackages.<name>` in a path where you've checked out source code of nodejs packag. It's also usefull for development.

**For your own nodejs projects**

This is an example of grunt package:

**default.nix**
```
{
  pkgs ? import <nixpkgs> {}
, stdenv ? pkgs.stdenv
, name ? "todos"
, version ? "0.0.1"
, src ? { outPath = ./.; name = name; }
, gruntArgs ? "build"
}:

with stdenv.lib;

let
  nodeOverrides = nodePackages: {
    by-version."grunt-autoprefixer"."0.7.4"  = nodePackages.by-version."grunt-autoprefixer"."0.7.4".override (p: {
      preBuild = ''
        tar -xvf $src && export src=$(pwd)/package
        substituteInPlace package/package.json --replace "\"autoprefixer\": \"./node_modules/autoprefixer/bin/autoprefixer\"" ""
      '';
    });
  };

  nodePackages = pkgs.callPackage (import <nixpkgs/pkgs/top-level/node-packages.nix>) {
    neededNatives =
      with pkgs; [python optipng libjpeg gifsicle] ++
      optional (stdenv.isLinux) pkgs.utillinux;
    self = recursiveUpdate nodePackages (nodeOverrides nodePackages);
    generated = ./package.nix;
  };

  tarball = pkgs.runCommand "${name}-${version}.tgz" { buildInputs = [ pkgs.nodejs ]; } ''
    mv `HOME=$PWD npm pack ${src}` $out
  '';

in pkgs.nodePackages.buildNodePackage {
  name = "${name}-${version}";
  src = [tarball];
  deps = (filter (v: nixType v == "derivation") (attrValues nodePackages));
  buildInputs = with pkgs; [tarball optipng libjpeg gifsicle];
  outputs = ["out" "www"];

  postInstall = ''
    cd $out/lib/node_modules/${name}
    grunt ${gruntArgs}

    # Tarballs
    ensureDir $out/nix-support
    ensureDir $out/tarballs
    tar -cvzf $out/tarballs/$name.tar.gz dist
    ln -s $src $out/tarballs/$name-src.tgz
    echo "file source-dist tarballs/$name-src.tgz" >> $out/nix-support/hydra-build-products
    echo "file binary-dist tarballs/$name.tgz" >> $out/nix-support/hydra-build-products
    echo "$name" >> $out/nix-support/hydra-release-name

    mv dist $www # Separate output for static html
  '';

  meta.description = "Todos frontend package";
  passthru.names = [ name ];
}
```
Generate `package.nix` using `npm2nix package.json package.nix`. Now you can simply run `nix-shell` and all relevant `node_packages` for development will be symlinked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3003
base-commit: f7c72829648675f7d5bb6d3220d0fe0bb3091ac7
