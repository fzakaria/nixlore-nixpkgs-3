From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] ddrescue: Enable cross-compilation
Date: Fri, 05 Jan 2018 19:51:14 +0000
Message-ID: <33480.patch.cbfaf2e021d6@nixpkgs.nixlore.dev>
In-Reply-To: <33480@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480/commits/cbfaf2e021d61c2695b384e0b6ec140eb743f160
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ddrescue/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/ddrescue/default.nix b/pkgs/tools/system/ddrescue/default.nix
index 5f439ccdb530..bf2ff5a62067 100644
--- a/pkgs/tools/system/ddrescue/default.nix
+++ b/pkgs/tools/system/ddrescue/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ lzip ];
 
   doCheck = hostPlatform == buildPlatform;
+  configureFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
 
   meta = with stdenv.lib; {
     description = "GNU ddrescue, a data recovery tool";
