From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow nixos-rebuild without NIX_REMOTE=daemon
Date: Tue, 01 Dec 2015 12:02:38 +0000
Message-ID: <11384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11384
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the only way to disable the use of NIX_REMOTE=daemon is to have the envvar undefined or with null string.

Neverthless, nixos-rebuild checks for the nix-daemon being alive, and in that case, it uses:

```
export NIX_REMOTE=${NIX_REMOTE:-daemon}
```

So, the only way to disable the remote in nixos-rebuild is to stop nix-daemon and unset NIX_REMOTE, all together.

One solution would be to allow NIX_REMOTE=0 or NIX_REMOTE=false in nix, but maybe someone can propose something simpler.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11384
