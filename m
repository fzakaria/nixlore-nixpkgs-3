From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wicd: fix missing dhclient.conf.template.default
Date: Sat, 22 Jun 2013 20:09:49 +0000
Message-ID: <668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/668
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally wicd places it's config (dhclient.conf.template.default) in /etc
during installation. This has been disabled in nixos, but unfortunately, noone
has pointed wicd to the correct place (/nix/store). This patch does it. Note, that
this patch cancels my previous attempt to fix the problem

---
GitHub: https://github.com/NixOS/nixpkgs/pull/668
base-commit: 01bc9204e004a517a93d07e6f5790e0d5a094fcd
