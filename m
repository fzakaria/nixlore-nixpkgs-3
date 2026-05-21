From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] leancrypto: fix execstack
Date: Thu, 21 May 2026 14:27:43 +0000
Message-ID: <522675.patch.1ace10509c2a@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/1ace10509c2afaa712a1a824007a2e0aee182d93
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leancrypto/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 1904b4bfe344..420db118f687 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -21,6 +21,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-7+GWgGJsclKUegFKByVIlQ+71AwRljUwQrsqA5r2iZQ=";
   };
 
+  patches = [
+    # Fix gnutls getting linked with execstack
+    (fetchpatch {
+      url = "https://github.com/smuellerDD/leancrypto/commit/5daff8c2cc76c5a032ac8508a34aedaaac29f59e.diff";
+      hash = "sha256-UDrfibrnN/PpYpH0a9OjF/mhoutuay2cCjWnetGWSbU=";
+    })
+  ];
+
   outputs = [
     "out"
     "doc"
