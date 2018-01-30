From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to (momentarily) disable overlays ?
Date: Tue, 30 Jan 2018 08:50:41 +0000
Message-ID: <34410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34410
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For some operations such as nix-index or when running nox-review, I would like to disable my overlay because I use my overlay as a kind of scratch nixpkgs but also because it feels impure.
When I run `nox-review wip` to check my PRs against master, I would like to make sure my overlay doesn't interfere in a way that makes the tests pass on my machine but not on a bare nixpkgs.

I've tried the following without success
```
export NIXPKGS_OVERLAYS="" nox-review`
`nix-shell -p nox --arg overlays '[]'`
```
and ended up moving my overlay folder :(

## Technical details
nixos-unstable/master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34410
