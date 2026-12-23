From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] materialize: disable debug info
Date: Wed, 23 Dec 2026 12:41:15 +0000
Message-ID: <606395.patch.cd0ad8b6e325@nixpkgs.nixlore.dev>
In-Reply-To: <606395@nixpkgs.nixlore.dev>
References: <606395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606395/commits/cd0ad8b6e325b670bc28ef206187089dcce37e2a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialize/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index 64f02dc80740..71654dafea2e 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -142,6 +142,9 @@ rustPlatform.buildRustPackage rec {
     CARGO_FEATURE_DYNAMIC_LINKING = 1;
     # Needed to get openssl-sys to use pkg-config.
     OPENSSL_NO_VENDOR = 1;
+
+    # Installed binaries are stripped during fixup, so delete.
+    CARGO_PROFILE_RELEASE_DEBUG = "false";
   };
 
   cargoHash = "sha256-+OREisZ/vw3Oi5MNCYn7u06pZKtf+2trlGyn//uAGws=";
