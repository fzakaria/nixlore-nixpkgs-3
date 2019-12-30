From: "Sean Haugh" <sean@lfo.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwebsockets: propagate openssl and libuv
Date: Mon, 30 Dec 2019 20:21:59 +0000
Message-ID: <76717.patch.6517ef04fe52@nixpkgs.nixlore.dev>
In-Reply-To: <76717@nixpkgs.nixlore.dev>
References: <76717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76717/commits/6517ef04fe521166a898e0822b7567dc922212aa
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebsockets/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index 732a529c21f4..c88003df8bab 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -12,7 +12,9 @@ let
       inherit sha256;
     };
 
-    buildInputs = [ openssl zlib libuv ];
+    buildInputs = [ zlib ];
+
+    propagatedBuildInputs = [ openssl libuv ];
 
     nativeBuildInputs = [ cmake ];
 
