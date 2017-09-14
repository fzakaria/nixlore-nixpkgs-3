From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] 3to2: rename py3to2 to work with callPackage
Date: Thu, 14 Sep 2017 18:30:24 +0000
Message-ID: <29388.patch.fad96f62d038@nixpkgs.nixlore.dev>
In-Reply-To: <29388@nixpkgs.nixlore.dev>
References: <29388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29388/commits/fad96f62d0380336856bcf8a6328ad905e96dbef
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73e4e79a4bcf..e1685dc8339a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -99,6 +99,8 @@ in {
 
   acoustics = callPackage ../development/python-modules/acoustics { };
 
+  py3to2 = callPackage ../development/python-modules/3to2 { };
+  # Left for backwards compatibility
   "3to2" = callPackage ../development/python-modules/3to2 { };
 
   aenum = callPackage ../development/python-modules/aenum { };
