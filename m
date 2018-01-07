From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ddrescue: Enable cross-compilation
Date: Sun, 07 Jan 2018 19:12:35 +0000
Message-ID: <33577.patch.ac19f60c9322@nixpkgs.nixlore.dev>
In-Reply-To: <33577@nixpkgs.nixlore.dev>
References: <33577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33577/commits/ac19f60c932239d95e5d00ef9efec76250056a2b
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
