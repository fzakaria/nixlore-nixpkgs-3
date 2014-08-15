From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: allow services.nixosManual.ttyNumber to take an integer
Date: Fri, 15 Aug 2014 11:47:23 +0000
Message-ID: <3608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3608
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `services.nixosManual.ttyNumber` was intended to take either an integer or a string, but it looks like `toString` is applied only [in some places](https://github.com/NixOS/nixpkgs/blob/29027fd1e12461fc5ff5722bea79df7ff4299599/nixos/modules/services/misc/nixos-manual.nix#L116): compare the [version 2009 of nixos-manual.nix](https://github.com/NixOS/nixpkgs/blob/da996583eef58371854e0c50f0bba3899e4441be/modules/services/misc/nixos-manual.nix) with the [current one](https://github.com/NixOS/nixpkgs/blob/29027fd1e12461fc5ff5722bea79df7ff4299599/nixos/modules/services/misc/nixos-manual.nix).  For me it would look more natural if it was an integer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3608
