From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove extraneous empty buildInputs specification.
Date: Thu, 19 Oct 2017 06:08:49 +0000
Message-ID: <30566.patch.b385ccbfefda@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566/commits/b385ccbfefdaa6447b30336c8098af40f53216ce
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/abc/libabc.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
index 148164eec2e9..9b2efd1b5ab9 100644
--- a/pkgs/applications/science/logic/abc/libabc.nix
+++ b/pkgs/applications/science/logic/abc/libabc.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
     sha256 = "09yvhj53af91nc54gmy7cbp7yljfcyj68a87494r5xvdfnsj11gy";
   };
 
-  buildInputs = [ ];
   preBuild = ''
     export buildFlags="CC=$CC CXX=$CXX LD=$CXX ABC_USE_NO_READLINE=1 libabc.a"
   '';
