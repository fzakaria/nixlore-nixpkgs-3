From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] guetzli: move pkgconfig from buildInputs to nativeBuildInputs
Date: Thu, 15 Jun 2017 11:58:35 +0000
Message-ID: <26595.patch.a5dae8beed3f@nixpkgs.nixlore.dev>
In-Reply-To: <26595@nixpkgs.nixlore.dev>
References: <26595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26595/commits/a5dae8beed3f2b6e386c7245a3698fbd0468145c
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/guetzli/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/guetzli/default.nix b/pkgs/applications/graphics/guetzli/default.nix
index f2ff36e77f62..8cb62d4c4495 100644
--- a/pkgs/applications/graphics/guetzli/default.nix
+++ b/pkgs/applications/graphics/guetzli/default.nix
@@ -7,7 +7,8 @@ stdenv.mkDerivation {
     sha256 = "1wy9wfvyradp0aigfv8yijvj0dgb5kpq2yf2xki15f605jc1r5dm";
     fetchSubmodules = true;
   };
-  buildInputs = [ libpng pkgconfig ];
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ libpng ];
 
   installPhase = ''
     mkdir -p $out/bin
