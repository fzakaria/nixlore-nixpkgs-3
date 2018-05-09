From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eid-mw: 4.1.19 -> 4.3.7
Date: Wed, 09 May 2018 15:28:35 +0000
Message-ID: <40229.patch.f4067f7b4093@nixpkgs.nixlore.dev>
In-Reply-To: <40229@nixpkgs.nixlore.dev>
References: <40229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40229/commits/f4067f7b4093ce1814e2c9d17b3734e205fc0f0b
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgent version bump as tax season is coming and 4.1.19 is not compatible
with firefox anymore.
---
 pkgs/tools/security/eid-mw/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
index a11b70917c8d..02e5e77c33e2 100644
--- a/pkgs/tools/security/eid-mw/default.nix
+++ b/pkgs/tools/security/eid-mw/default.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation rec {
   name = "eid-mw-${version}";
-  version = "4.1.19";
+  version = "4.3.7";
 
   src = fetchFromGitHub {
     sha256 = "191c74kxfrfb894v8y4vi2iygyffjy9jjq5fj7cnnddgwai5n3c5";
@@ -58,5 +58,6 @@ stdenv.mkDerivation rec {
       and remove all ~/.pki and/or /etc/pki directories no longer needed.
     '';
     platforms = platforms.linux;
+    maintainers = with maintainers; [ bfortz ];
   };
 }
