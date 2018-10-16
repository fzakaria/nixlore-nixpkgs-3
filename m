From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System git version suffix is not computed correctly when nixpkgs is a git worktree
Date: Tue, 16 Oct 2018 07:16:39 +0000
Message-ID: <48539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48539
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When you build the system configuration from a nixpkgs that is a git worktree, you don't get a nice git short hash of the nixpkgs revision.

### Steps to reproduce

1. Clone nixpkgs somewhere. (`/etc/nixpkgs`)
2. Navigate to the checkout.
3. `git worktree add ...` checkout another branch somewhere else (`/etc/nixpkgs2`)
4. Set `NIX_PATH=nixpkg=/etc/nixpkgs2:nixos-config=/etc/nixos/configuration.nix`
5. `nixos-rebuild build`

Note that the output at the end lacks the git version suffix.

I was told to look here: https://github.com/NixOS/nixpkgs/blob/master/lib/trivial.nix#L95-L118

It seems obvious what the problem is, I just don't have time to try to fix it now.

I assume we'd want to do something like adding another branch to the conditional, "isGitWorktree" that checks to see if there's a `.git` _file_ and if so, use the path inside the file to use with `lib.commitIdFromGitRepo`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48539
