From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] samba: Use built in kerberos
Date: Thu, 15 Jan 2015 22:48:00 +0000
Message-ID: <5796.patch.6b17264e08ea@nixpkgs.nixlore.dev>
In-Reply-To: <5796@nixpkgs.nixlore.dev>
References: <5796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5796/commits/6b17264e08eaa96d0a1b24f635769ea80d4e8b16
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afe7947e4f13..4f6b49902864 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8973,7 +8973,8 @@ let
 
   samba4 = callPackage ../servers/samba/4.x.nix {
     python = python2;
-    kerberos = libheimdal;
+    # Samba is tightly coupled to kerberos so let it provide its own
+    kerberos = null;
     gnutls = gnutls33;
     cups = if stdenv.isDarwin then null else cups;
     pam = if stdenv.isDarwin then null else pam;
