From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inaccesible info pages
Date: Sun, 06 Dec 2015 13:16:38 +0000
Message-ID: <11500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11500
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`info` pages get less and less accessible with packages getting multiple-outputs and as `closure-size` branch get updated.

E.g. currently I can't access `gcc`'s info pages from NixOS altogether except by directly browsing `/nix/store` because
- `wrapCC` in `master` doesn't export any `doc` outputs, so one can't put that into `buildEnv` in NixOS. So I thought I'd just fix that, but then
- `wrapCC` in `closure-size` splits `info` and `man` from `doc` and exports `man` in the default output, but `info`, again, gets completely ignored.

I propose that
- `wrapCC` should reexport all non-default outputs for a given compiler (no idea how one is to implement that),
- NixOS gets `environment.doc.man` (which `programs.man`, if it were to continue to exist, should imply), `environment.doc.info` (as a bonus `texinfo` becomes optional in NixOS), and, possibly, `environment.doc.share/other` (for those who don't want to see `/run/current-system/sw/share/doc`), that together control what gets imported from `environment.systemPackages` (I can do that).

As the result, everyone get's happy:
- I get to read all the docs in my lovely emacs bunker with no internet access,
- people that refetch their documentation from the internet every time they need it get the chance to tell google everything about what they are going about at the moment while saving their precious 25Mb (or ~700Mb in case you use `ghcWithHoogle` with a ton of stuff) of disk space.

[1] top-level issue #11499

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11500
