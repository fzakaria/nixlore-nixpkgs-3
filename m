From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's almost impossible to override the gcc version without patching nixpkgs.
Date: Tue, 22 Dec 2026 12:05:13 +0000
Message-ID: <516528.c7950138930@nixpkgs.nixlore.dev>
In-Reply-To: <516528@nixpkgs.nixlore.dev>
References: <516528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516528#issuecomment-7950138930
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that impossible, you can override "versions.nix" through an IFD.
```nix
snapMajor = "17";
snapVersion = "17.0.0.20261220";
snapHash = "sha256-3dOsxNBX8Y9gxB3wyJr2w86N/IF2uu70eLi3nAYazyA=";

# copy pkgs/development/compilers/gcc and wrap its versions.nix
gccDerivationSrc = pkgs.path + "/pkgs/development/compilers/gcc";
patchedGccDir = pkgs.runCommand "nixpkgs-gcc-snapshot" { } ''
  cp -r ${gccDerivationSrc} $out
  chmod -R u+w $out
  mv $out/versions.nix $out/versions-orig.nix

  cat > $out/versions.nix <<'EOF'
  let
    orig = import ./versions-orig.nix;
  in
  orig // {
    fromMajorMinor =
      v: if v == "${snapMajor}" then "${snapVersion}" else orig.fromMajorMinor v;
    srcHashForVersion =
      v: if v == "${snapVersion}" then "${snapHash}" else orig.srcHashForVersion v;
  }
  EOF
'';

ga68-unwrapped =
  (pkgs.callPackage patchedGccDir {
    name = "ga68";
    majorMinorVersion = snapMajor;
    noSysDirs = pkgs.stdenv.cc.cc.noSysDirs or true;
    langC = true;
    langCC = true;
    langFortran = false;
    profiledCompiler = false;
  }).overrideAttrs (old: {
    configureFlags =
      (map (
        f: if pkgs.lib.hasPrefix "--enable-languages=" f then "${f},algol68" else f
      ) (old.configureFlags or [ ]))
      ++ [ "--disable-bootstrap" ];
  });

ga68 = pkgs.wrapCCWith {
  cc = ga68-unwrapped;
  name = "ga68";
  extraBuildCommands = ''
    wrap ga68 "$wrapper" "$ccPath/ga68"
  '';
};
```
Still is something that should be fixed. I will open a PR.

Apparently there also a new in-progress gcc/ng which doesn't seem to have this problem
https://github.com/NixOS/nixpkgs/blob/83407d744d358239f0544804dcf2fb898cd48a5a/pkgs/development/compilers/gcc/ng/default.nix#L6
