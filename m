From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.praw fails to build on nixos-unstable
Date: Tue, 02 Jul 2019 01:20:09 +0000
Message-ID: <64086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64086
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I had i3pystatus fail to build because of a pytest error with praw on unstable.
I tried to bump praw from 6.0.0 to 6.3.1 but it requires a new dep websocket-client that doesn't look packaged thus I ended up ditching it from i3pystatus dependencies. Maybe we should do the same upstream and provide a leaner i3pystatus as it's not a core plugin anyway (and fails https://github.com/NixOS/nixpkgs/issues/51810).
https://github.com/praw-dev/praw

### Steps to reproduce
nix build python3Packages.praw -f channel:nixos-unstable


## Technical details


 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0, NixOS, 19.09.git.0a7b2ab (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(teto): `""`
 - channels(root): `""`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64086
