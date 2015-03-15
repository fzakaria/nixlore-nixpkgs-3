From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Handle Sqitch manual
Date: Sun, 15 Mar 2015 15:14:10 +0000
Message-ID: <6817.patch.d73e5d6fbceb@nixpkgs.nixlore.dev>
In-Reply-To: <6817@nixpkgs.nixlore.dev>
References: <6817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6817/commits/d73e5d6fbceb8fb7cc055aacf421d955b417c754
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/sqitch/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/sqitch/default.nix b/pkgs/development/tools/misc/sqitch/default.nix
index dcf0710c5d32..bef21abc0f07 100644
--- a/pkgs/development/tools/misc/sqitch/default.nix
+++ b/pkgs/development/tools/misc/sqitch/default.nix
@@ -6,7 +6,9 @@ stdenv.mkDerivation rec {
   builder = writeScript (name + "-builder.sh") ''
     . ${stdenv}/setup
     mkdir -p $out/bin
-    cp ${sqitchModule}/bin/sqitch $out/bin
+    for d in bin/sqitch etc lib share ; do
+      ln -s ${sqitchModule}/$d $out/$d
+    done
     fixupPhase
     wrapProgram $out/bin/sqitch \
       --prefix PERL5LIB : \
