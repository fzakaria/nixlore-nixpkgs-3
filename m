From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] leancrypto: fix execstack
Date: Sat, 12 Dec 2026 15:19:23 +0000
Message-ID: <601400.patch.1ace10509c2a@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/1ace10509c2afaa712a1a824007a2e0aee182d93
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151923.Pott4w8gghgy-Ig4Yq1cbALRXpx1fZA5ltEVYpYH-C4@z>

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
