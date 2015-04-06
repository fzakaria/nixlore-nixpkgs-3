From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs master breaks nixops 372333a9e243c1dc58280ba08c5c1ade3ae86a59 on Darwin
Date: Mon, 06 Apr 2015 21:33:38 +0000
Message-ID: <7222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
psnively@Ragnarok ~/projects/nixops[master*]$ nix-env -iA build.x86_64-darwin -f release.nix
installing ‘nixops-1.3pre0_abcdef’
error: infinite recursion encountered
(use ‘--show-trace’ to show detailed location information)
psnively@Ragnarok ~/projects/nixops[master*]$ git log
commit 372333a9e243c1dc58280ba08c5c1ade3ae86a59
Author: Rob Vermaas <rob.vermaas@gmail.com>
Date:   Wed Apr 1 14:01:27 2015 +0000

    route53: Pass ttl on DELETE. Previously, if ttl was changed, the deploy would fail with an error about mismatch in the values of the DELETE request.  Should fix #223.
```
This is with nixpkgs at d751367d70931bd706fae390a08000cc3dee9aaa.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7222
