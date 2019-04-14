From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] numatop: platforms
Date: Sun, 14 Apr 2019 18:23:33 +0000
Message-ID: <59501.patch.49ed37b4f31e@nixpkgs.nixlore.dev>
In-Reply-To: <59501@nixpkgs.nixlore.dev>
References: <59501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59501/commits/49ed37b4f31e407804efe06a6d43bd1f9bcb8b85
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/numatop/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/numatop/default.nix b/pkgs/os-specific/linux/numatop/default.nix
index c41510f4f88f..80f14b568eda 100644
--- a/pkgs/os-specific/linux/numatop/default.nix
+++ b/pkgs/os-specific/linux/numatop/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
     homepage = https://01.org/numatop;
     license = licenses.bsd3;
     maintainers = with maintainers; [ dtzWill ];
-    platforms = stdenv.lib.platforms.all;
+    platforms = [
+      { kernel.name = "linux"; cpu.family = "x86"; }
+      { kernel.name = "linux"; cpu.family = "power"; }
+    ];
   };
 }
