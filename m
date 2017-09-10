From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Predictable interface names changed in Qemu VMs
Date: Sun, 10 Sep 2017 12:15:15 +0000
Message-ID: <29197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29197
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On different machines with different Qemu-based virtualizations (libvirt from nixpkgs, $cloudhosters), the network interfaces namens changed from 17.03 to 17.09. ~~Presumably this has to do with a systemd upgrade.~~ It's due to a kernel config change, see https://github.com/NixOS/nixpkgs/issues/29197#issuecomment-330574684.

For example: enp0s3 becomes ens3.

This breaks existing networking configs and renders the machine unreachable via the network if a static configuration is used or dhcpcd is configured to run on specific interfaces.

This either needs to be fixed before the release (use old naming by patching system or similar) or we need a big fat warning in the release notes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29197
