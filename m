From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Node2nix doesn't support the `nodejs-13_x` packageset
Date: Sun, 19 Jan 2020 19:54:04 +0000
Message-ID: <78044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78044
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Node2nix doesn't support the `nodejs-13_x` packageset introduced by https://github.com/NixOS/nixpkgs/pull/71799. 

Currently, some manual intervention is required to update the nodejs packages  besides running `pkgs/development/node-packages/generate.sh`. See https://github.com/NixOS/nixpkgs/pull/78037/files

We need to update `node2nix` to handle this new packageset. This issue will be used to track the progress.

**TODO**

1. [x] Fix node2nix. (me) [PR opened](https://github.com/svanderburg/node2nix/pull/169)
2. [ ] ~Release a new node2nix version. (@svanderburg )~ Project unmaintained.
2. [x] Create a nix-community repo (@Mic92 )
3. [x] Release a new node2nix version (@Mic92 ) https://github.com/nix-community/node2nix/commit/25439feee8fdc1ac5604927b4284983088d0b3d3
4. [x] Update nixpkgs to use this newly released version.
5. [x] Re-Generate the `node-13_x` packageset. https://github.com/NixOS/nixpkgs/pull/82228

CC. @asymmetric @marsam @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78044
