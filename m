From: "Matthew Harm Bekkema" <mbekkema97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] steam workaround: Convert && to if statements
Date: Tue, 07 Aug 2018 11:02:01 +0000
Message-ID: <44602.patch.f16eb864ba41@nixpkgs.nixlore.dev>
In-Reply-To: <44602@nixpkgs.nixlore.dev>
References: <44602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44602/commits/f16eb864ba41f43d63bb52639999bcec944775c4
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 6ec8f7243028..5015108aaeb2 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -180,11 +180,12 @@ in buildFHSUserEnv rec {
   profile = ''
     # Workaround for issue #44254 (Steam cannot connect to friends network)
     # https://github.com/NixOS/nixpkgs/issues/44254
-    test -z ''${TZ+x} &&
-    new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')" &&
-    export TZ="$new_TZ"
-    # Above, the use of intermediate variable `new_TZ` is necessary to ensure
-    # that `TZ` is left alone if the grep fails.
+    if [ -z ''${TZ+x} ]; then
+      new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
+      if [ $? -eq 0 ]; then
+        export TZ="$new_TZ"
+      fi
+    fi
 
     export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
   '' + extraProfile;
