From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lot of applications marked "linux-only" are also compatible with darwin
Date: Thu, 14 Feb 2019 16:50:46 +0000
Message-ID: <55770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55770
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of programs have the `meta.platforms` value setup to `lib.platform.linux` (or even the string `x86_64-linux`). But in reality it is also available to darwin OS: most of the servers / cli tools.

- clog-cli
- most go and rust packages

I wrote a small (dirty and incomplete) script to give a try for go, rust, python3 packages (I assume that they are better candidates for this task).

At the moment, I already found ~100 packages where the platform just need to be updated no other path/dependency to change in order to build it

I now have several questions:

1. Should I create 100 PR mentioning the various maintainers to let this be upstream ? Or just one ?
2. Wouldn't it be interesting to include an hydra job doing this job (with some heuristic to determine which packages could be compatible) in order to ease the use with darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55770
