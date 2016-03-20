From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemd-with-cryptsetup -> systemd_with_cryptsetup.
Date: Sun, 20 Mar 2016 11:22:01 +0000
Message-ID: <14074.patch.bcdaa065f862@nixpkgs.nixlore.dev>
In-Reply-To: <14074@nixpkgs.nixlore.dev>
References: <14074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14074/commits/bcdaa065f862b5e1519a8893a538e209eb4d95d5
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f0759c19fa3..2fd830f7a191 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11025,7 +11025,7 @@ let
     cryptsetup = null; # Infinite recusion
   };
 
-  systemd-with-cryptsetup = appendToName "-with-cryptsetup" (systemd.override {
+  systemd_with_cryptsetup = appendToName "-with-cryptsetup" (systemd.override {
     inherit cryptsetup;
   });
 
