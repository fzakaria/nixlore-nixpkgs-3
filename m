From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beamPackages.hackney doesn't build
Date: Sun, 30 Apr 2017 20:33:49 +0000
Message-ID: <25363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25363
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-build -A beamPackages.hackney` fails for me on master. I believe the problem is that `mix`, invoked by the `buildPhase` of `buildMix`, finds the dep `idna`, but not its metadata, so insists on trying to fetch it, which is disallowed in offline mode. The fix I found was to revise `buildMix.buildPhase` to include `export MIX_NO_DEPS=1`, but I'm uncertain if this is appropriate for all builds.

### Steps to reproduce
`nix-build -A beamPackages.hackney`

### Technical Details
* System: "17.09.git.a62bc943cd"
* Nix version: nix-env (Nix) 1.12pre5152_915f62fa
* Nixpkgs version: 17.09.git.a62bc943cd (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25363
