From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: try to get Nix fallback from new channel first
Date: Thu, 21 Feb 2019 01:04:35 +0000
Message-ID: <56115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56115
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If our old Nix can’t evaluate the Nixpkgs channel, try the fallback
from the new channel /first/. That way we can upgrade Nix to a newer
version and support breaking changes to Nix (like seen in the upgrade
o Nix 2.0).

This change should be backported to older NixOS versions! It would enable users to go from pre-Nix 2.0 NixOS to NixOS requiring 2.0.

Using this patch I was able to update from NixOS 17.09 to NixOS 19.03pre.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56115
base-commit: de2bb1094b7213d0604dc1d978dd1edd209c653e
