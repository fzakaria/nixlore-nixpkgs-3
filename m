From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Fri, 21 Sep 2018 11:06:43 +0000
Message-ID: <38231.c423496358@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-423496358
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a (at least temporary) solution for the yarn2nix problem: https://github.com/moretea/yarn2nix/pull/75

If you want to experiment with it, here is a derivation that uses my branch of yarn2nix to build it. But for now, it only starts an empty editor without any interaction, there is some glue missing and I can't figure it out. If someone has an idea on what exactly is missing, I'd be happy for input.

```
{ runCommand, electron, callPackage, ...}: 
let 
  yarn2nix = callPackage ( builtins.fetchTarball { 
    url = "https://github.com/phryneas/yarn2nix/archive/8a6b9dcf7cef8840eb7bc64d7639bad566af2e9d.tar.gz " ;
    sha256 = "0ih11vcd9ad5y13877bxz7ijsykhqwdfwmvwhic3xlgcdhxji80v";
  }) {};
in
(yarn2nix.mkYarnPackage rec {
  name = "oni";
  version = "v0.3.6";
  src = builtins.fetchTarball { 
    url = "https://github.com/onivim/oni/archive/${version}.tar.gz" ;
    sha256 = "10rfm5kxwim6010jhg8v0jz5s2mndb34vgx8bd083a9givlib9v4";
  };
  yarnLock = runCommand "yarn.lock" {} ''
      cp ${src}/yarn.lock .
      chmod +w yarn.lock
      ${yarn2nix.yarn2nix}/bin/yarn2nix --no-nix --lockfile yarn.lock
      cp yarn.lock $out
  '';

  extraBuildInputs = [ electron ];
  installPhase = ''
    sed -i 's/npm install &&//' vim/core/oni-plugin-typescript/package.json
    sed -i '/"declaration":/s/true/false/' vim/core/oni-plugin-typescript/tsconfig.json

    yarn build

    mkdir -p $out/{lib,bin}
    cp -r * $out/lib

    echo \"${electron}/bin/electron\" \"$out/lib/lib/main/src/main.js\" > $out/bin/oni
    chmod +x $out/bin/oni
  '';
})
```
