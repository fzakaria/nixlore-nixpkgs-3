From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_13: 1.13.7 -> 1.13.8, go_1_12: 1.12.16 -> 1.12.17
Date: Sat, 15 Feb 2020 06:17:23 +0000
Message-ID: <80165.c586559128@nixpkgs.nixlore.dev>
In-Reply-To: <80165@nixpkgs.nixlore.dev>
References: <80165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80165#issuecomment-586559128
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` build 746 packages and 4 failed to build: `blsd`, `gitAndTools.grv`, `gitaly`, `python38Packages.aria2p` with unrelated reasons.

blsd, grv and gitaly failed b/c of the wrong libgit2 version, I'm currently investigating the reason for it, here is the example output:
```
builder for '/nix/store/sib6dszinjv8ycsmfdjz4rinn7vyirgj-blsd-2017-07-27.drv' failed with exit code 1; last 10 log lines:
  configuring
  unpacking source archive /nix/store/558shbs6cs1738fj6b4q0721z7276pnq-git2go-14280de
  building
  runtime/cgo
  net
  github.com/libgit2/git2go
  # github.com/libgit2/git2go
  go/src/github.com/libgit2/git2go/git_dynamic.go:10:3: error: #error "Invalid libgit2 version; this git2go supports libgit2 v0.27
"
     10 | # error "Invalid libgit2 version; this git2go supports libgit2 v0.27"
        |   ^~~~~
```
