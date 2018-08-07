From: "Matthew Harm Bekkema" <mbekkema97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] steam workaround: Add comment explaining `new_TZ`
Date: Tue, 07 Aug 2018 11:02:00 +0000
Message-ID: <44602.patch.1319492f74fa@nixpkgs.nixlore.dev>
In-Reply-To: <44602@nixpkgs.nixlore.dev>
References: <44602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44602/commits/1319492f74fa7444843d903e13140fd0624adc00
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 2852f74eae6b..6ec8f7243028 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -183,6 +183,8 @@ in buildFHSUserEnv rec {
     test -z ''${TZ+x} &&
     new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')" &&
     export TZ="$new_TZ"
+    # Above, the use of intermediate variable `new_TZ` is necessary to ensure
+    # that `TZ` is left alone if the grep fails.
 
     export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
   '' + extraProfile;
