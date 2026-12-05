From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/68] rPackages.zuhttp: fix build
Date: Sat, 05 Dec 2026 20:28:36 +0000
Message-ID: <598093.patch.0cfad8c97be4@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/0cfad8c97be4fbb828656224b1ee6dda6dd5b530
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202836.twztDzsDIV3MowQ0_98fFxB6T7M0kt-OBZj17A2JJck@z>

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a33635b19011..b4450bae0c46 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1162,6 +1162,7 @@ let
       cargo
       rustc
     ];
+    zuhttp = [ pkgs.pkg-config ];
     # keep-sorted end
   };
 
@@ -1998,6 +1999,10 @@ let
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ xz ];
     yyjsonr = [ pkgs.zlib ];
     zlib = [ pkgs.zlib ];
+    zuhttp = with pkgs; [
+      openssl
+      zlib
+    ];
     # keep-sorted end
   };
 
