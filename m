From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Remove unnecessary propagatedBuildInputs line
Date: Thu, 19 Mar 2015 12:03:36 +0000
Message-ID: <6895.patch.566cd9ba19fe@nixpkgs.nixlore.dev>
In-Reply-To: <6895@nixpkgs.nixlore.dev>
References: <6895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6895/commits/566cd9ba19fe9fcc4ea87accf9f99edb2c901392
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/sqitch/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/sqitch/default.nix b/pkgs/development/tools/misc/sqitch/default.nix
index bef21abc0f07..c4c8e065bc55 100644
--- a/pkgs/development/tools/misc/sqitch/default.nix
+++ b/pkgs/development/tools/misc/sqitch/default.nix
@@ -2,7 +2,6 @@
 stdenv.mkDerivation rec {
   name = "sqitch-0.999";
   buildInputs = [ makeWrapper ];
-  propagatedNativeBuildInputs = [ sqitchModule ];
   builder = writeScript (name + "-builder.sh") ''
     . ${stdenv}/setup
     mkdir -p $out/bin
@@ -12,12 +11,10 @@ stdenv.mkDerivation rec {
     fixupPhase
     wrapProgram $out/bin/sqitch \
       --prefix PERL5LIB : \
-      "$(for i in "$propagatedNativeBuildInputs" ; do
-           for j in $(cat $i/nix-support/propagated-native-build-inputs) ; do
-             echo -n "$j"/lib/perl5/site_perl:
-           done
+      "$(for i in $(cat ${sqitchModule}/nix-support/propagated-native-build-inputs) ; do
+           echo -n "$i"/lib/perl5/site_perl:
          done
-         echo "$propagatedNativeBuildInputs"/lib/perl5/site_perl
+         echo ${sqitchModule}/lib/perl5/site_perl
         )"
   '';
 }
