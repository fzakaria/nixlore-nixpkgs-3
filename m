From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix relies on /bin/sh being a symlink to bash
Date: Thu, 31 Dec 2015 08:40:50 +0000
Message-ID: <12046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12046
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`postfix-script`](https://github.com/vdukhovni/postfix/blob/bbe8bc4/postfix/conf/postfix-script#L232) calls `post-install` using `/bin/sh` (non-official repo, but I couldn't find anything better to link to). In nixpkgs, [`post-install`](https://github.com/nixos/nixpkgs/blob/929e734/pkgs/servers/mail/postfix/3.0.nix#L49-L50) is a wrapper that uses bash.

When the wrapper is called using `/bin/sh` that is a symlink to bash (like in nixos), it works fine. However if it's not bash the wrapper will fail with "Bad substitution". I have only tested with dash on ubuntu, but the same thing should happen to a more vanilla sh too, because the wrapper uses bash' array syntax.

I'll try to submit a patch against postfix upstream to remove the use of `SHELL` (which looks inconsistent and unneeded anyway), but before a new release lands, does it make sense to have a patch in nixpkgs too?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12046
