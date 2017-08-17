From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Thu, 17 Aug 2017 04:14:42 +0000
Message-ID: <28053.c322964344@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-322964344
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build 449b820, however it fails due to security vulnerabilities in webkitgtk-2.4.11:

```
nix-build -I "nixpkgs=/home/ryant/p/nixpkgs" -A pkgs.gnome3_24 --show-traceerror: while evaluating the attribute ‘buildInputs’ of the derivation ‘bijiben-3.24.0’ at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:77:11:
while evaluating ‘getOutput’ at /home/ryantm/p/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:50:15, called from undefined position:
while evaluating the attribute ‘webkitgtk24x-gtk3’ at /home/ryantm/p/nixpkgs/pkgs/top-level/all-packages.nix:10570:3:
while evaluating ‘callPackageWith’ at /home/ryantm/p/nixpkgs/lib/customisation.nix:113:35, called from /home/ryantm/p/nixpkgs/pkgs/top-level/all-packages.nix:10570:23:
while evaluating ‘makeOverridable’ at /home/ryantm/p/nixpkgs/lib/customisation.nix:72:24, called from /home/ryantm/p/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /home/ryantm/p/nixpkgs/pkgs/development/libraries/webkitgtk/2.4.nix:1:1, called from /home/ryantm/p/nixpkgs/lib/customisation.nix:74:12:
while evaluating ‘mkDerivation’ at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:15:5, called from /home/ryantm/p/nixpkgs/pkgs/development/libraries/webkitgtk/2.4.nix:16:1:
while evaluating ‘addPassthru’ at /home/ryantm/p/nixpkgs/lib/customisation.nix:135:22, called from /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:145:7:
while evaluating anonymous function at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/check-meta.nix:5:1, called from /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:146:22:
while evaluating ‘throwEvalHelp’ at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/check-meta.nix:126:19, called from /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/check-meta.nix:192:17:
Package ‘webkitgtk-2.4.11’ in /home/ryantm/p/nixpkgs/pkgs/development/libraries/webkitgtk/2.4.nix:21 is marked as insecure, refusing to evaluate.


Known issues:

 - WSA-2017-0002
 - WSA-2017-0001
 - WSA-2016-0006
 - WSA-2016-0005
 - WSA-2016-0004

You can install it anyway by whitelisting this package, using the
following methods:

a) for `nixos-rebuild` you can add ‘webkitgtk-2.4.11’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "webkitgtk-2.4.11"
       ];
     }

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
‘webkitgtk-2.4.11’ to `permittedInsecurePackages` in
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "webkitgtk-2.4.11"
       ];
     }
```
