From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hackage-packages.nix: systemd and spacecookie use wrong versions of dependencies
Date: Fri, 06 Dec 2019 21:29:51 +0000
Message-ID: <75119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spacecookie` is currently marked as broken, since in its dependencies `systemd` is specified instead of `systemd_2_2_0` which would be required (constraint `>= 2.1.0`). `systemd_2_2_0` in turn is also broken, since it uses `network` instead of `network_3_1_1_1` which would be needed.

From looking at `hackage2nix` I couldn't figure out, what exactly goes wrong when figuring out the dependencies and their constraints for those two packages.

Any pointers helping me to fix this would be appreciated!

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75119
