From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit builds git for target rather than host when cross compiling
Date: Tue, 27 Nov 2018 16:15:51 +0000
Message-ID: <51119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51119
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When cross compiling a package that defines its src variable using fetchgit, the fetchgit derivation is built for the target environment, and hence, transitively the git it builds is also for target even though it needs to run on host (in order to check out the source to be built). Presumably same is true for other fetchers except fetchurl.

I have a workaround of having a separate pkgs for which crossSystem is overriden to be null and use that for fetchgit.

### Steps to reproduce

    {system ? builtins.currentSystem, crossSystem ? null, config ? {}}:
    let
     pkgs=(import /home/user/oss/nixpkgs) { inherit system crossSystem config; };
    in pkgs.stdenv.mkDerivation rec {

      name = "testfornix" ;
     src = pkgs.fetchgit {
       url = "file:///home/user/testrepo/";
       sha256 =  "1xs9m5h2h14p9zim2hn87c3hby3as6nwx6vy04pyjmawiw5xsvxx";
     };
     }

fails when cross compiling  with for example:

nix-build   --arg crossSystem '(import <nixpkgs/lib>).systems.examples.mingwW64'

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51119
