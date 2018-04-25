From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] harfbuzz: avoid rebuilds
Date: Wed, 25 Apr 2018 18:54:33 +0000
Message-ID: <39502.patch.10267bfc9073@nixpkgs.nixlore.dev>
In-Reply-To: <39502@nixpkgs.nixlore.dev>
References: <39502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39502/commits/10267bfc9073174871772a34ebafd4c946a9f09f
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/harfbuzz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index ff60afc1f2be..383f7f60f9bf 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -30,10 +30,10 @@ stdenv.mkDerivation {
 
   configureFlags = [
     # not auto-detected by default
-    "--with-coretext=${if withCoreText then "yes" else "no"}"
     "--with-graphite2=${if withGraphite2 then "yes" else "no"}"
     "--with-icu=${if withIcu then "yes" else "no"}"
-  ];
+  ]
+    ++ stdenv.lib.optional withCoreText "--with-coretext=yes";
 
   nativeBuildInputs = [ pkgconfig libintl ];
 
