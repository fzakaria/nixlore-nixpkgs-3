From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gosmore: r30811 -> r31801, fix sha256
Date: Mon, 07 Dec 2015 14:52:54 +0000
Message-ID: <11524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11524
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing another broken build (see https://hydra.nixos.org/build/28630074). I've also updated the svn revision. Successfully built and tested on nixpkgs-unstable and rebased onto master.

I have only very briefly tested the application itself, however the last revision to the core source code is r30327 so this update doesn't affect any of the code. The only difference for this project is in the "map-icons" external (currently at revision 31801), which as far as I can tell only contains data, so this should mostly keep working.

A wider issue is that svn does not lock externals at a specific revision if not properly set up - this being a limitation of subversion itself of course - so this project will keep breaking its hash on every commit to the external...

cc @7c6f434c (Michael Raskin) @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11524
base-commit: 9a350d5f1e1b3f983ef5adf420d56d08983be9ed
