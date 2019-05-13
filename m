From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] MIN Restrict to Linux
Date: Mon, 13 May 2019 05:52:32 +0000
Message-ID: <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/43f14e6e98bc6d7dc139c1f4428e48ebaee557d4
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/blast/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index f1b9242f855e..ad737c6699d6 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -99,7 +99,10 @@ stdenv.mkDerivation rec {
     similarity between biological sequences'';
     homepage = https://blast.ncbi.nlm.nih.gov/Blast.cgi;
     license = licenses.publicDomain;
-    platforms = platforms.unix;
+
+    # Version 2.10.0 fails on Darwin
+    # See https://github.com/NixOS/nixpkgs/pull/61430
+    platforms = platforms.linux;
     maintainers = with maintainers; [ luispedro ];
   };
 }
