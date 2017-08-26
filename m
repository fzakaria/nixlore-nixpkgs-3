From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flyway: simplify install phase
Date: Sat, 26 Aug 2017 10:52:25 +0000
Message-ID: <28586.patch.5749dd2c5b61@nixpkgs.nixlore.dev>
In-Reply-To: <28586@nixpkgs.nixlore.dev>
References: <28586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28586/commits/5749dd2c5b61830734d26801b6b653f6f08f13d3
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flyway/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/flyway/default.nix b/pkgs/development/tools/flyway/default.nix
index d97ddc80d684..6233b9c6bdb4 100644
--- a/pkgs/development/tools/flyway/default.nix
+++ b/pkgs/development/tools/flyway/default.nix
@@ -12,12 +12,8 @@
       dontBuild = true;
       dontStrip = true;
       installPhase = ''
-        mkdir -pv $out/bin
-        mkdir -pv $out/share/flyway
-        cp -v -r sql $out/share/flyway
-        cp -v -r jars $out/share/flyway
-        cp -v -r lib $out/share/flyway
-        cp -v -r drivers $out/share/flyway
+        mkdir -p $out/bin $out/share/flyway
+        cp -r sql jars lib drivers $out/share/flyway
         makeWrapper "${jre_headless}/bin/java" $out/bin/flyway \
           --add-flags "-Djava.security.egd=file:/dev/../dev/urandom" \
           --add-flags "-cp '$out/share/flyway/lib/*:$out/share/flyway/drivers/*'" \
