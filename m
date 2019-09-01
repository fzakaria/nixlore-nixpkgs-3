From: "Averell Dalton" <averell+nixpkgs@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: fix build
Date: Sun, 01 Sep 2019 20:06:09 +0000
Message-ID: <67901.patch.5306d4ed63eb@nixpkgs.nixlore.dev>
In-Reply-To: <67901@nixpkgs.nixlore.dev>
References: <67901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67901/commits/5306d4ed63eb0b20466187a51c4c11606ad696b3
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6638473874f6..172f47a06b06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4938,7 +4938,9 @@ in
 
   nestopia = callPackage ../misc/emulators/nestopia { };
 
-  netatalk = callPackage ../tools/filesystems/netatalk { };
+  netatalk = callPackage ../tools/filesystems/netatalk {
+    openssl = openssl_1_0_2;
+  };
 
   netcdf = callPackage ../development/libraries/netcdf { };
 
