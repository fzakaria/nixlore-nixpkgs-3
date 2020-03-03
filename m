From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satallax: fix build with GCC 9
Date: Tue, 03 Mar 2020 06:03:39 +0000
Message-ID: <81588.patch.6de5517bc3e8@nixpkgs.nixlore.dev>
In-Reply-To: <81588@nixpkgs.nixlore.dev>
References: <81588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81588/commits/6de5517bc3e884f4d32ab49556b81b6718df8892
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/satallax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/logic/satallax/default.nix b/pkgs/applications/science/logic/satallax/default.nix
index 7249eb991d38..3881f8aabea2 100644
--- a/pkgs/applications/science/logic/satallax/default.nix
+++ b/pkgs/applications/science/logic/satallax/default.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  # Fix build with GCC 9
+  NIX_CFLAGS_COMPILE = "-fpermissive";
+
   postBuild = "echo testing; ! (bash ./test | grep ERROR)";
 
   installPhase = ''
