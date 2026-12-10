From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] socat: add fedora patch for openssl 4
Date: Thu, 10 Dec 2026 21:05:58 +0000
Message-ID: <600497.patch.45bea46f0798@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/45bea46f0798606d7a297eb85ad8f5d724c0006f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socat/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/so/socat/package.nix b/pkgs/by-name/so/socat/package.nix
index 31b7d228a650..a53931c94b2d 100644
--- a/pkgs/by-name/so/socat/package.nix
+++ b/pkgs/by-name/so/socat/package.nix
@@ -19,6 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JbxkdikrLmFCIJicd7C2/Kh7slJdl0ezGmY5sftgJBg=";
   };
 
+  patches = [
+    # openssl 4.0 makes the asn1 string types opaque, so use the correct
+    # accessor functions instead.
+    (fetchurl {
+      name = "openssl4-compat.patch";
+      url = "https://src.fedoraproject.org/rpms/socat/raw/7f8555fcc934f2ed25b05ed40a5d41c8857ab193/f/socat-1.8.1.0-openssl4.patch";
+      hash = "sha256-ZiWPsbH2UjatjajL+2iUhTVkI+fygNyOUk3AEsEaVoc=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs test.sh
     substituteInPlace test.sh \
