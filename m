From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: Build Tegra PCI support.
Date: Tue, 17 Oct 2017 22:55:25 +0000
Message-ID: <30524.patch.5f23a8d496d9@nixpkgs.nixlore.dev>
In-Reply-To: <30524@nixpkgs.nixlore.dev>
References: <30524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30524/commits/5f23a8d496d99d4cd83e623155fc71525a52e099
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 7aeb4d88e515..9ce697a1f7a9 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -545,6 +545,9 @@ rec {
       # Cavium ThunderX stuff.
       PCI_HOST_THUNDER_ECAM y
 
+      # Nvidia Tegra stuff.
+      PCI_TEGRA y
+
       # The default (=y) forces us to have the XHCI firmware available in initrd,
       # which our initrd builder can't currently do easily.
       USB_XHCI_TEGRA m
