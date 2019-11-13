From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: seq imported from ELPA while already provided by Emacs
Date: Wed, 13 Nov 2019 15:14:22 +0000
Message-ID: <73346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73346
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Packages with potentially newer versions available inside Emacs will be overriden by ELPA
packages.

I am running an overlay with Emacs (27) built from master. On Emacs (27) master the
package `seq` has the built-in version `2.21`. The `seq` package provided by ELPA is
`2.20`.

This is currently not an issue since Emacs has not been upgraded to 27. But when it does,
this is going to cause a nasty "issue":
https://lists.gnu.org/archive/html/bug-gnu-emacs/2019-11/msg00918.html

**To Reproduce**

Steps to reproduce the behavior:
1. `nix-shell --pure -p 'emacs26WithPackages (p: [p.melpaPackages.beacon])' --run 'emacs -Q --batch --eval "(princ load-path)"'`
2. Inspect the load-path and notice that it includes the seq-2.20 elpa package.

**Expected behavior**

Perhaps not `seq-2.20` not included in the load-path...

This is kind of the expected behavior, but I am raising this issue as from next version if
not a new seq package is released to ELPA, people will end up in an infinite loop.

**Additional context**
Add any other context about the problem here.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.10, NixOS, 20.03.git.7def2eb1207 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `master @ 85f3d86bea7`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73346
