From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: Use mktemp -d in nix-prefetch-git.
Date: Mon, 25 Aug 2014 13:10:57 +0000
Message-ID: <3784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3784
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I'm doing a PR here for review, because I'm not sure if there is a particular reason why we have used `$$` so far. The main reason for doing this is that I've stumbled on collisions because of this from within the Hydra evaluator.**

Use mktemp instead of relying on `$$` to not collide with an existing path.

Quoting the Bash manual about `$$`:

> Expands to the process ID of the shell. In a () subshell, it expands to the process ID of the current shell, not the subshell.

So, this is different from `$BASHPID`:

> Expands to the process ID of the current bash process. This differs from $$ under certain circumstances, such as subshells that do not require bash to be re-initialized.

But even `$BASHPID` is prone to race conditions if the process IDs wrap around, so to be on the safe side, we're using mktemp here.

Cc: @edolstra, @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3784
base-commit: 39b1e2fffc60f6603d8b0daa9f1dd55960311c49
