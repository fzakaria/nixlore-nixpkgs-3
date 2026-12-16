From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsecret: add pkgConfigModules/testMetaPkgConfig
Date: Wed, 16 Dec 2026 19:59:35 +0000
Message-ID: <603385.patch.39f249e6005b@nixpkgs.nixlore.dev>
In-Reply-To: <603385@nixpkgs.nixlore.dev>
References: <603385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603385/commits/39f249e6005b25cedab5bc630e89e569a0c33f45
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsecret/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 1d97a2280b22..7674f28d8090 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -30,6 +30,7 @@
   tpm2-tss,
   tpm2-abrmd,
   libsecret,
+  testers,
 }:
 
 assert abrmdSupport -> withTpm2Tss;
@@ -210,6 +211,8 @@ stdenv.mkDerivation (finalAttrs: {
         withTpm2Tss = true;
         abrmdSupport = true;
       };
+
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
@@ -226,5 +229,9 @@ stdenv.mkDerivation (finalAttrs: {
       else
         glib.meta.platforms;
     inherit (glib.meta) maintainers teams;
+    pkgConfigModules = [
+      "libsecret-1"
+      "libsecret-unstable"
+    ];
   };
 })
