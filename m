From: "yogsototh" <yogsototh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Purescript fail to build on darwin
Date: Sun, 01 Jul 2018 05:31:44 +0000
Message-ID: <42833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42833
X-GitHub-Login: yogsototh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

purescript fail to build in unstable. The error message is

~~~
/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/bcl9zj60h52p47dy85s326mdrqx52417-clang-5.0.2/bin/clang: Argument list too long
`cc' failed in phase `Linker'. (Exit code: 126)
~~~

as a side note, I get a lot of those warning during the build: `clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]`.

I don't really see how I can help in fixing that issue. Note that building purescript from source appear to work and link correclty.

### Steps to reproduce

writes this in `shell.nix`:
~~~
let
  redbot-ui-src = { outPath = ./.; name = "redbot-ui"; };
  unpinned = import <nixpkgs> {};
  pkgs = import (unpinned.fetchFromGitHub
         { owner = "NixOS";
           repo = "nixpkgs";
           rev = "060a98e9f4ad879492e48d63e887b0b6db26299e";
           sha256= "1lzvp3md0hf6kp2bvc6dbzh40navlyd51qlns9wbkz6lqk3lgf6j";
         }) {};
in
  pkgs.stdenv.mkDerivation {
    name = "redbot-ui";
    src = redbot-ui-src;
    buildInputs = [ pkgs.nodejs-9_x
                    pkgs.nodePackages.npm
                    pkgs.nodePackages.pulp
                    pkgs.psc-package
                    pkgs.purescript
                  ];
    buildPhase = ''
      npm install psc-package
      node node_modules/psc-package/bin/psc-package.js build
      pulp browserify --to dist/app-prod.js
    '';
  installPhase = ''
    mv ./dist $out
  '';
  }
~~~

then try to start it:

`nix-shell`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.6.0, macOS 10.13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(yaesposi): `"nixpkgs-18.09pre142355.41cdec2e513"`
 - channels(root): `"nixpkgs-18.03pre129189.c2fbd472a4e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42833
