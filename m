From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/samba: cleanup and update defaults
Date: Wed, 04 Feb 2015 19:25:01 +0000
Message-ID: <6152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6152
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba didn't work OOTB (because of invalid and not existing directories). Also, defaults were repetitive w.r.t. samba's own defaults and plain invalid somewhere. This cleans up samba's configuration, moves needed things into configuration header and changes default data directories (they were a mix of STD and FHS styles before).

These changes are breaking (primarily because of private directory change)! However, because this was broken for me for nearly two months (and I was lazy to fix it), I thought of this as a sign to fix the mess before it's more widely used.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6152
base-commit: 6a042a92721066cb179f7307ab77d80e9c1c908b
