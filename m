From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] mosh: pin llvmPackages_7
Date: Mon, 13 Apr 2020 13:40:50 +0000
Message-ID: <85151.patch.3bcbaa6710b4@nixpkgs.nixlore.dev>
In-Reply-To: <85151@nixpkgs.nixlore.dev>
References: <85151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85151/commits/3bcbaa6710b4e28dee2bd86f88238e7cd6f923c1
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89e75eeca595..362559971bf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5356,7 +5356,9 @@ in
     docbook-xsl = docbook_xsl;
   };
 
-  mosh = callPackage ../tools/networking/mosh { };
+  mosh = callPackage ../tools/networking/mosh {
+    stdenv = if stdenv.cc.isClang then llvmPackages_7.stdenv else stdenv;
+  };
 
   mpage = callPackage ../tools/text/mpage { };
 
