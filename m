From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nginx: Flag to build with debugging and parallel builds
Date: Wed, 27 Jun 2018 23:39:19 +0000
Message-ID: <42687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42687
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to use nginx's `debug log level, such as

    https://docs.nginx.com/nginx/admin-guide/monitoring/debugging/

as described on

		https://docs.nginx.com/nginx/admin-guide/monitoring/debugging/

nginx needs to be compiled with `--with-debug`.

As mentioned there, upstream "nginx PLUS" packages bring two different nginx
binaries (`nginx` and `nginx-debug`); for nixpkgs we at least want to at least
add a convenient flag to enable it.

---

A second commit enables parallel building.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42687
base-commit: 3688ab8f5d524cd54fd3f4e3d820d82f77f2940d
