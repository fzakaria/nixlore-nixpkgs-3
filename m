From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flashplayer: changed source origin
Date: Sat, 12 Dec 2015 12:41:09 +0000
Message-ID: <11648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11648
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not merge yet, this PR needs test and feedback.

Implementation of #11571 

This PR goal is to fix the flashplayer source not found error during `nixos-rebuild`.

Details:
Currently `flashplayer` is not cached in the binary cache, and the used `src` keeps only the newest version. 
If a `nixos-rebuild` is run after upstream has pushed a new version,  a source build of flashplayer is triggered and fails due to source not found, aborting the update.

I mainly changed the source origin and merged the code in `builder.sh` in the main derivation.
This should hopefully not introduce breaking changes and the derivation is building fine on my machine.
I don't have a 32 bit machine and am not familiar on how to test `flashplayer`, so feedback and testing is very appreciated.
Please also let me know if there are possible improvements.

cc maintainer @enolan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11648
base-commit: 8908fa880cf9722acb354325df709bf39daea560
