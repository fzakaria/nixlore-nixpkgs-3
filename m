From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: tmpOnTmpfs size option
Date: Wed, 15 Mar 2017 10:15:57 +0000
Message-ID: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`boot.tmpOnTmpfs` defaults to the tmpfs defaults: 50% of RAM.
What do you think about making it configurable? tmpfs has no real overhead when not used and just like normal memory, it can be swapped out if memory gets tight.

### Motivation:
I have a hp microserver n40l with 8GB RAM and i can't rebuild the linux kernel with `nixos-rebuild boot -j 1 -I nixpkgs=$HOME/nixpkgs`, as my /tmp fills up even though i have a bit of RAM left.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23912
