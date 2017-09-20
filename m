From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override stdenv phases with empty strings
Date: Wed, 20 Sep 2017 00:45:11 +0000
Message-ID: <29583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29583
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Likely because the stdenv derivation phases are controlled by environment variables, they can't be overridden by empty strings.  So doing something like:

`stdenv.mkDerivation {
    fixupPhase = "";
}`

still runs the default fixupPhase, but:

`stdenv.mkDerivation {
    fixupPhase = "echo not fixing";
}`

will not.  This is not what a user would likely be expecting.  This limitation should either be documented or fixed.

## Technical details

* System: 17.03.1825.df7e518568 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1825.df7e518568"
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29583
