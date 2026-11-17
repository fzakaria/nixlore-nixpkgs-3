From: "BUGL Benjamin / EVVA Wien" <b.bugl@evva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] segger-jlink: deactivate resumable downloads
Date: Tue, 17 Nov 2026 13:01:47 +0000
Message-ID: <589505.patch.68704c8c6aaf@nixpkgs.nixlore.dev>
In-Reply-To: <589505@nixpkgs.nixlore.dev>
References: <589505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589505/commits/68704c8c6aaf6b01521b3e8d90ecdcf0b2aae3aa
X-GitHub-Login: benjaminbugl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-jlink/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index deb4fd651e2a..92968ba40543 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -56,6 +56,7 @@ let
       inherit url;
       inherit (platform) hash;
       curlOpts = "--data accept_license_agreement=accepted";
+      resumable = false;
     };
 
   qt4-bundled = callPackage ./qt4-bundled.nix { inherit src version; };
