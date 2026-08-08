From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/45] systemd: set udev /dev/kvm default mode to 0660
Date: Sat, 08 Aug 2026 19:58:53 +0000
Message-ID: <550583.patch.afdc71192559@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/afdc7119255999ae0cd249f10ca3fd1c801a3653
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 9a3f01572e32..430a47334681 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -540,6 +540,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "system-gid-max" "999")
     (lib.mesonOption "tty-gid" "3") # tty in NixOS has gid 3
 
+    # Set /dev/kvm udev mode to a more secure default
+    (lib.mesonOption "dev-kvm-mode" "0660")
+
     # DNS/DNSSEC
     (lib.mesonOption "ntp-servers" "0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
 
