From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Handle Sqitch manual
Date: Thu, 19 Mar 2015 12:03:35 +0000
Message-ID: <6895.patch.d73e5d6fbceb@nixpkgs.nixlore.dev>
In-Reply-To: <6895@nixpkgs.nixlore.dev>
References: <6895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6895/commits/d73e5d6fbceb8fb7cc055aacf421d955b417c754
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
