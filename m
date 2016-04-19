From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldb: strip non-standart binaries
Date: Tue, 19 Apr 2016 12:01:58 +0000
Message-ID: <14821.patch.50080e0d6509@nixpkgs.nixlore.dev>
In-Reply-To: <14821@nixpkgs.nixlore.dev>
References: <14821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14821/commits/50080e0d650948ef20e009883151cac7beb4a875
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ldb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/ldb/default.nix b/pkgs/development/libraries/ldb/default.nix
index d266a97535e6..1e3e6a52c825 100644
--- a/pkgs/development/libraries/ldb/default.nix
+++ b/pkgs/development/libraries/ldb/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
     "--builtin-libraries=replace"
   ];
 
+  stripDebugList= [ "bin" "lib" "modules" ]; # also strip modules.
+
   meta = with stdenv.lib; {
     description = "a LDAP-like embedded database";
     homepage = http://ldb.samba.org/;
