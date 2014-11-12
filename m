From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: root and user got locked
Date: Wed, 12 Nov 2014 06:22:23 +0000
Message-ID: <4955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4955
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Problem**: I must have upgraded something during today and at some point I could no longer sudo. I rebooted and couldn't log in. Checking /etc/shadow showed all accounts were locked with ! passwords.

**Workaround**: I rebooted into the NixOS live CD, mounted the partition, removed the 'x' from /etc/passwd for root (to disable pass encryption), found the passwd binary in the mounted Nix store and changed the password for root. This let me log in and change my user account.

**Configuration**: I had `users.mutableUsers = false` which I think was recently changed (I've now flipped this in my config, to ensure this doesn't happen in the future) and I'm using NixOS unstable which I built some time today (11/11/2014)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4955
