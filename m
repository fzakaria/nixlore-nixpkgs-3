From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: fix arm builds
Date: Sun, 17 Apr 2016 03:43:24 +0000
Message-ID: <14772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14772
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] Linux

numa has zero support on arm and fails to build, mariadb works without numa enabled, on x86 linux this change results in zero rebuilds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14772
base-commit: a832a71c2c8d7bb8a9afb19f03a8f616de48a490
