From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zc_buildout_nix: 2.2.1 -> 2.4.0 | fix to prefer "system" packages
Date: Wed, 22 Jul 2015 21:51:40 +0000
Message-ID: <8950.c123877296@nixpkgs.nixlore.dev>
In-Reply-To: <8950@nixpkgs.nixlore.dev>
References: <8950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8950#issuecomment-123877296
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with the following:

buildout.cfg:
```
[buildout]
parts = pelican

[pelican]
recipe = zc.recipe.egg
eggs = pelican
```
default.nix
```
with import <nixpkgs> {}; {
  myEnv = stdenv.mkDerivation {
    name = "myEnv";
    buildInputs = with python27Packages; [
      pkgs.glibcLocales
      pkgs.pandoc
      pkgs.git
      mock
      nose
      markdown
      beautifulsoup4
      lxml
      typogrify
      zc_buildout_nix
    ];
    shellHook = ''
      export SSL_CERT_FILE=~/.nix-profile/etc/ca-bundle.crt
    '';
  };
}
```
I think it's a nice approach and It works great, merging...
