From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] doclifter: python -> python2
Date: Sat, 11 Jan 2020 23:13:52 +0000
Message-ID: <77535.patch.72ca57bbae63@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/72ca57bbae63cfac5bad546e03a9df5c1844133b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/doclifter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/doclifter/default.nix b/pkgs/development/tools/misc/doclifter/default.nix
index fe86a22b7f49..46e0aeab585a 100644
--- a/pkgs/development/tools/misc/doclifter/default.nix
+++ b/pkgs/development/tools/misc/doclifter/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, python}:
+{stdenv, fetchurl, python2}:
 
 stdenv.mkDerivation {
   name = "doclifter-2.19";
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
     url = http://www.catb.org/~esr/doclifter/doclifter-2.19.tar.gz;
     sha256 = "1as6z7mdjrrkw2kism41q5ybvyzvwcmj9qzla2fz98v9f4jbj2s2";
   };
-  buildInputs = [ python ];
+  buildInputs = [ python2 ];
   
   makeFlags = [ "PREFIX=$(out)" ];
   
