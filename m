From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Include mkDerivation arguments in the result as a debugging tool
Date: Sun, 09 Nov 2014 12:36:15 +0000
Message-ID: <4910.patch.89c432988a2c@nixpkgs.nixlore.dev>
In-Reply-To: <4910@nixpkgs.nixlore.dev>
References: <4910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4910/commits/89c432988a2c181126cf80aa470695d9530d7063
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 038afc585c28..af60641789ed 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -140,7 +140,10 @@ let
           # Pass through extra attributes that are not inputs, but
           # should be made available to Nix expressions using the
           # derivation (e.g., in assertions).
-          (attrs.passthru or {}));
+          (attrs.passthru or {}))
+	  # Make initial inputs available for debugging
+	  // { mkDerivationArguments = attrs; }
+	  ;
 
       # Utility flags to test the type of platform.
       isDarwin = system == "x86_64-darwin";
