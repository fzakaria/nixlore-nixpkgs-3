From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade docker to 1.1.2 and add docker module
Date: Sun, 27 Jul 2014 22:13:54 +0000
Message-ID: <3391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3391
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of module has disabled socketActivation, because until
nixos upgrade systemd to at least 214, systemd does not support
SocketGroup. So socket is created with "root" group when
socketActivation enabled. Should be fixed as soon as systemd upgraded.

Includes changes from #3015 and supersedes #3028

(It's my first nixos module, so feel free to critique me)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3391
base-commit: e57249ab20f01041628842ea1d84eae15fa75dc8
