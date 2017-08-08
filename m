From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No "buildTarget" for buildPhase
Date: Tue, 08 Aug 2017 19:13:28 +0000
Message-ID: <28047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28047
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build phases like installPhase and checkPhase have various "target" variables which control the make target invoked during the phase.  But for some reason buildPhase does not.  Can this be added?

### Workaround

It looks like the current workaround is to use buildFlags instead (GNU HURD derivation does this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/gnu/hurd/default.nix#L82)

## Technical details

* Nixpkgs version: 17.03.1556.4d1e1d07f9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28047
