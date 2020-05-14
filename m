From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] podman, etc packages: switch to buildGoModule
Date: Thu, 14 May 2020 07:48:58 +0000
Message-ID: <87794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87794
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/86376 allows us to use `buildGoModule` with a vendor folder.

`runc` currently doesn't work with `buildGoModule`. It will in the next release, I think we can wait for then to switch over as I don't think hacking around it is worth it, especially as `runc` is widely used.

`cri-o` already has an open PR for this change #86378

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87794
base-commit: 1694c0b3f7ab9416f266e719001f74116878e1fa
