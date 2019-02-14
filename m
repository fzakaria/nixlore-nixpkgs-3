From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kernel: adding required config
Date: Thu, 14 Feb 2019 10:25:34 +0000
Message-ID: <55755.patch.5437af132267@nixpkgs.nixlore.dev>
In-Reply-To: <55755@nixpkgs.nixlore.dev>
References: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755/commits/5437af132267d03a4eb0958c3c307ab4d073f67e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/powertop/default.nix   | 4 ++++
 pkgs/tools/virtualization/mininet/default.nix | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/powertop/default.nix b/pkgs/os-specific/linux/powertop/default.nix
index 54fdfb354d1f..c4ad80fe19b7 100644
--- a/pkgs/os-specific/linux/powertop/default.nix
+++ b/pkgs/os-specific/linux/powertop/default.nix
@@ -29,6 +29,10 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Analyze power consumption on Intel-based laptops";
+    requiredKernelConfig = [
+      (stdenv.lib.kernel.isEnabled "CPU_FREQ_STAT" )
+      (stdenv.lib.kernel.isEnabled "CPU_FREQ" )
+    ];
     homepage = https://01.org/powertop;
     license = licenses.gpl2;
     maintainers = with maintainers; [ fpletz ];
diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
index a2f4b1650876..f609ccdb6492 100644
--- a/pkgs/tools/virtualization/mininet/default.nix
+++ b/pkgs/tools/virtualization/mininet/default.nix
@@ -44,5 +44,8 @@ stdenv.mkDerivation rec {
     };
     homepage = https://github.com/mininet/mininet;
     maintainers = with maintainers; [ teto ];
+    requiredKernelConfig = [
+      (stdenv.lib.kernel.isEnabled "NET_NS" )
+    ];
   };
 }
