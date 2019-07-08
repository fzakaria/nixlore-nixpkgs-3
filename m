From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] !fixup
Date: Mon, 08 Jul 2019 20:43:29 +0000
Message-ID: <64460.patch.5bbfd6513bae@nixpkgs.nixlore.dev>
In-Reply-To: <64460@nixpkgs.nixlore.dev>
References: <64460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64460/commits/5bbfd6513bae6005ba6c52a7cbe0341ff3c267e7
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cdrtools/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/cdrtools/default.nix b/pkgs/applications/misc/cdrtools/default.nix
index 5d3390349b51..607b9e72a9c2 100644
--- a/pkgs/applications/misc/cdrtools/default.nix
+++ b/pkgs/applications/misc/cdrtools/default.nix
@@ -11,9 +11,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./fix-paths.patch ];
 
-  buildInputs =
-    stdenv.lib.optionals (!stdenv.isDarwin) [ acl libcap ]
-    ++ stdenv.lib.optionals stdenv.isDarwin [ Carbon IOKit ];
+  buildInputs = if stdenv.isDarwin then [ Carbon IOKit ] else [ acl libcap ];
 
   postPatch = ''
     sed "/\.mk3/d" -i libschily/Targets.man
