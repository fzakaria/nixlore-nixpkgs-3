From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_while_evaluating_the_attribute_=E2=80=98pkgs=E2=80=99_of?= =?utf-8?q?_the_derivation_=E2=80=98all=E2=80=99_(cannot_convert_a_functio?= =?utf-8?q?n_to_JSON)?=
Date: Thu, 04 May 2017 20:42:14 +0000
Message-ID: <25510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25510
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I wish to override some things inside the androidenv/ directory in nixpkgs. I copied it across:
```
cp -r  /nix/store/h82ygfj6rx1cwxpi21l8b0a1gb4jmfvp-nixos-17.03.1082.4aab5c5798/nixos/pkgs/development/mobile/androidenv ./
```
and created a config.nix:
```
# nix-env -i all
# https://github.com/kamilchm/.nixpkgs/blob/master/config.nix

with import <nixpkgs> {};

{
    allowUnfree = true;
    packageOverrides = pkgs_: with pkgs_; {
        androidenv = callPackage ./androidenv {
            pkgs_i686 = pkgsi686Linux;
        };
	
        all = with pkgs; buildEnv {
            name = "all";
            paths = [
                androidenv
	    ];
        };
    };
}
```
### Steps to reproduce
```
$ nix-env -i all --show-trace
warning: there are multiple derivations named ‘all’; using the first one
replacing old ‘all’
installing ‘all’
error: while evaluating the attribute ‘pkgs’ of the derivation ‘all’ at /nix/store/h82ygfj6rx1cwxpi21l8b0a1gb4jmfvp-nixos-17.03.1082.4aab5c5798/nixos/pkgs/build-support/trivial-builders.nix:7:14:
cannot convert a function to JSON
```
## Technical details
```
$ nixos-version
17.03.1082.4aab5c5798 (Gorilla)

$ nix-env --version
nix-env (Nix) 1.11.8

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1082.4aab5c5798"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25510
