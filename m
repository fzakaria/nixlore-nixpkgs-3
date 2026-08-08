From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/86] systemd: set udev /dev/kvm default mode to 0660
Date: Sat, 08 Aug 2026 19:59:34 +0000
Message-ID: <550583.patch.1855535b464b@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/1855535b464b7051ada061f5933d3078d0ec11ad
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e42f89ad8e95..8a3f7790d2cd 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -464,6 +464,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "sshconfdir" "")
     (lib.mesonOption "sshdconfdir" "no")
 
+    # KVM
+    # Set /dev/kvm udev mode to a more secure default
+    (lib.mesonOption "dev-kvm-mode" "0660")
+
     # RPM
     # This stops building/installing RPM specific tools.
     (lib.mesonOption "rpmmacrosdir" "no")
