From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.isStorePath': Don't error on lists-of-derivations as input
Date: Sun, 16 Aug 2015 13:35:46 +0000
Message-ID: <9278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9278
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out rather painfully that `lib.isStorePath` errors when given lists-of-derivations like `[ pkgs.emacs ]`.

This leads to unintuitive error messages if you accidentally put lists of derivations inside `environment.systemPackages`.

Test: 

`lib.isStorePath [pkgs.emacs]` 

=>

`error: cannot coerce a list to a string, at /home/moritz/dev/nixpkgs/lib/strings.nix:224:73`

One solution suggested in IRC by @bennofs is wrapping the whole thing in `tryEval`, but we're unsure about the performance implications.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9278
