From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] beekeeper-studio: fix Kerberos support
Date: Sun, 27 Dec 2026 22:14:39 +0000
Message-ID: <608241.patch.271128eba833@nixpkgs.nixlore.dev>
In-Reply-To: <608241@nixpkgs.nixlore.dev>
References: <608241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608241/commits/271128eba8339982e758aed784d13aa0c46bb359
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/be/beekeeper-studio/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index bb5cbee55c4e..1fcb4a33839a 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -36,6 +36,7 @@
   systemdLibs,
   libGL,
   krb5,
+  e2fsprogs,
   unixodbc,
 }:
 
@@ -101,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     libgbm
     krb5
+    e2fsprogs
     unixodbc
   ];
 
@@ -146,6 +148,10 @@ stdenv.mkDerivation (finalAttrs: {
           libGL
         ]
       } $out/opt/beekeeper-studio/beekeeper-studio-bin
+
+    # Link the libraries that the Kerberos addon loads with dlopen.
+    patchelf --add-needed libgssapi_krb5.so.2 --add-needed libcom_err.so.2 \
+      $out/opt/beekeeper-studio/resources/app.asar.unpacked/node_modules/kerberos/build/Release/kerberos.node
   '';
 
   passthru.updateScript = ./update.sh;
