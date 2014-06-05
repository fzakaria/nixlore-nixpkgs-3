From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default linux headers do not match the linux kernel
Date: Thu, 05 Jun 2014 08:52:41 +0000
Message-ID: <2832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2832
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos unstable, `uname -r`: `3.12.20`, but `nix-store -qR /run/current-system|grep linux-headers`: `/nix/store/x76l1l04vnhw82hv6iwcvcchp3f51304-linux-headers-3.7.1`.

That's because in all-packages we have `linuxHeaders = linuxHeaders_3_7;`. Is that correct? Shouldn't linux headers be 3.12 as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2832
