From: "aarushth" <aarush.thadani@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: add dbus to runtime libraries
Date: Mon, 14 Dec 2026 21:04:47 +0000
Message-ID: <602487.patch.e7c798a07172@nixpkgs.nixlore.dev>
In-Reply-To: <602487@nixpkgs.nixlore.dev>
References: <602487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602487/commits/e7c798a0717233f387270793c969693408f65e72
X-GitHub-Login: aarushth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapfast/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index 7fd7803f37d1..1b3ec3f488c6 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -20,6 +20,7 @@
   libxcursor,
   libxi,
   libxrandr,
+  dbus,
   liberation_ttf,
   apple-sdk_15,
 }:
@@ -33,6 +34,7 @@ let
     libxcursor
     libxi
     libxrandr
+    dbus
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
