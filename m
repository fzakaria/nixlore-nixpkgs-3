From: "hvdijk" <hvdijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix lighttpd modules for gitweb
Date: Mon, 11 Aug 2014 22:01:16 +0000
Message-ID: <3546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3546
X-GitHub-Login: hvdijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.lighttpd.gitweb.enable` to `true` doesn't enable the required lighttpd modules to actually make it work. The problem is that `or` and `||` don't mean the same thing: `or` falls back to the second operand if the first is not defined, whereas `||` is the normal logical operator. When `cfg.cgit.enable` is defined, as `false`, the expressions don't have the desired effect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3546
base-commit: d06eef88c9b8ea9b15d6a9674b9a82a0d17a3366
