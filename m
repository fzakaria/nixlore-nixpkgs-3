From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dnscrypt-wrapper: fix rotate script failing to restart the service
Date: Fri, 05 Jan 2018 01:45:49 +0000
Message-ID: <33444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33444
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sorry it took me a while to notice this.
There is an issue with ca54a86: when the script runs as a normal user `systemctl restart dnscrypt-wrapper` fails with "Interactive authentication required." so dnscrypt-wrapper it's never restarted.
There a two possible solutions I can think of: running it as root (as it was before) and fixing the permission after or adding a polkit rule. I'd prefer not running as root since it's not really needed.

###### Things done
- [x] Tested the rotate script in a VM

---
cc @makefu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33444
base-commit: c01cfb9e01c6925034119e7e027720e306e9043b
