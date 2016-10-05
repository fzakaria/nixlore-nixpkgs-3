From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] atlassian-confluence: fix hash
Date: Wed, 05 Oct 2016 15:06:16 +0000
Message-ID: <19263.patch.90e6803ae21f@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/90e6803ae21f3a9f1a57587ef870b7f4e0ad1cc5
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/confluence.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index b0a01ac3d5d1..0c6077bb1b37 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.atlassian.com/software/confluence/downloads/binary/${name}.tar.gz";
-    sha256 = "1f7v2fb4408zj84vh8m9axlv841k312djpk3d24gsgabsmx552mb";
+    sha256 = "07v31lr2jyh90ynjv6f61jh8wkry6lx02nm3yra02920k4y0w22a";
   };
 
   phases = [ "unpackPhase" "buildPhase" "installPhase" ];
@@ -24,4 +24,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     cp -rva . $out
   '';
+
+  meta = with stdenv.lib; {
+    license = licenses.unfree;
+  };
 }
