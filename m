From: "Matthew Harm Bekkema" <mbekkema97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] steam: Set TZ to detected timezone on startup
Date: Tue, 07 Aug 2018 11:01:58 +0000
Message-ID: <44602.patch.4b18916e7fc3@nixpkgs.nixlore.dev>
In-Reply-To: <44602@nixpkgs.nixlore.dev>
References: <44602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44602/commits/4b18916e7fc31a2f570487c19427833cb9db06a0
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for issue #44254 (Steam cannot connect to friends network)
---
 pkgs/games/steam/chrootenv.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 4de5f6608186..d2d9bf3fdb7a 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -178,6 +178,12 @@ in buildFHSUserEnv rec {
   '';
 
   profile = ''
+    # Workaround for issue #44254 (Steam cannot connect to friends network)
+    # https://github.com/NixOS/nixpkgs/issues/44254
+    test -z ''${TZ+x} &&
+    new_TZ="$(readlink -f /etc/localtime | grep -o '(?<=/zoneinfo/).*$' -P)" &&
+    export TZ="$new_TZ"
+
     export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
   '' + extraProfile;
 
