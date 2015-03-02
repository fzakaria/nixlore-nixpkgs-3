From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] Porting the jdk hack about the 10-year timezones to icedtea
Date: Mon, 02 Mar 2015 08:18:09 +0000
Message-ID: <6626.patch.5da890f72543@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/5da890f72543d2277f91050e135322b4e0cdc08e
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Based on 3279579bc4f7fcee4061585a33e637a828c833b8)
---
 pkgs/development/compilers/icedtea/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/icedtea/default.nix b/pkgs/development/compilers/icedtea/default.nix
index 15cf616cc30d..d662374ced93 100644
--- a/pkgs/development/compilers/icedtea/default.nix
+++ b/pkgs/development/compilers/icedtea/default.nix
@@ -78,6 +78,14 @@ with srcInfo; stdenv.mkDerivation {
     substituteInPlace openjdk/jdk/make/common/shared/Defs-utils.gmk --replace '/bin/echo' '${coreutils}/bin/echo'
     substituteInPlace openjdk/corba/make/common/shared/Defs-utils.gmk --replace '/bin/echo' '${coreutils}/bin/echo'
 
+    # (Copied from openjdk expression
+    # Real ugly hack until we can update openjdk. Without this openjdk fails with:
+    #   Error: time is more than 10 years from present: 1104530400000
+    # See:
+    #   http://permalink.gmane.org/gmane.os.netbsd.devel.pkgsrc.user/20888
+    sed -i 's|TR=TRL;2004-12-31-22-00-00;TRY|TR=TRY|' \
+        openjdk/jdk/src/share/classes/java/util/CurrencyData.properties
+
     patch -p0 < ${./cppflags-include-fix.patch}
     patch -p0 < ${./fix-java-home.patch}
   '';
