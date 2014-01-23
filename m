From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: Properly handle btrfs subvolumes
Date: Thu, 23 Jan 2014 01:00:44 +0000
Message-ID: <1575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1575
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `nixos-generate-config` assumes that if two mount points come from the same device one is a bind mount. This assumption fails for btrfs subvolumes (which differentiate the devices by a mount option)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1575
