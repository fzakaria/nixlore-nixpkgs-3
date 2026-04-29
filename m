From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freerdp: use the macOS 15 SDK for NSPasteboard access on Darwin
Date: Wed, 29 Apr 2026 05:50:13 +0000
Message-ID: <514651.patch.7ca6d7ae5197@nixpkgs.nixlore.dev>
In-Reply-To: <514651@nixpkgs.nixlore.dev>
References: <514651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514651/commits/7ca6d7ae5197edc565f6bdf828014669e7865095
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 840ea1a3ae03..6f03b55dab8e 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -8,6 +8,7 @@
   libxslt,
   pkg-config,
   alsa-lib,
+  apple-sdk_15,
   faac,
   faad2,
   ffmpeg,
@@ -166,7 +167,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withUnfree [
     faac
-  ];
+  ]
+  # The shadow server uses NSPasteboard.accessBehavior, introduced in macOS 15.4.
+  ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_15;
 
   # https://github.com/FreeRDP/FreeRDP/issues/8526#issuecomment-1357134746
   cmakeFlags = [
