From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmaster: fix build with Rust 1.100
Date: Sat, 26 Dec 2026 11:01:53 +0000
Message-ID: <607599.patch.90d3bd69ea0f@nixpkgs.nixlore.dev>
In-Reply-To: <607599@nixpkgs.nixlore.dev>
References: <607599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607599/commits/90d3bd69ea0f43144f3a38bb2dfb7e413b03cb6b
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error[E0277]: a value of type `!` cannot be built from an iterator over elements of type `()`

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/po/portmaster/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 5a4743aabab2..d41a9718508b 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -96,6 +96,12 @@ let
         --replace-fail \
           "libayatana-appindicator3.so.1" \
           "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+
+      # Fixes the build with Rust 1.100, as wl-clipboard-rs 0.8.2 does.
+      substituteInPlace $cargoDepsCopy/*/wl-clipboard-rs-0.8.1/src/copy.rs \
+        --replace-fail \
+          "let result: Result<_, _> = results" \
+          "let result: Result<(), _> = results"
     '';
 
     nativeBuildInputs = [
