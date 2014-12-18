From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: fix -I flag
Date: Thu, 18 Dec 2014 19:47:46 +0000
Message-ID: <5390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5390
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current processing of -I flag in `nixos-install` breaks `name=value`-style parameters -- from reading the code, it's actually completely broken (as it appends /mnt for path that would be already used in chroot). This removes that additional processing, though if someone uses relative paths, I can try to improve this further.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5390
base-commit: 86971fd33bfb127981645d86d2a066e6b020171a
