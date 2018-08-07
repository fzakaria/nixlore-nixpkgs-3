From: "Matthew Harm Bekkema" <mbekkema97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] steam workaround: Move -P argument next to grep
Date: Tue, 07 Aug 2018 11:01:59 +0000
Message-ID: <44602.patch.7e1e77429d50@nixpkgs.nixlore.dev>
In-Reply-To: <44602@nixpkgs.nixlore.dev>
References: <44602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44602/commits/7e1e77429d50a2a06bb224e5e989a14a49d615de
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes reading the code easier, as one would know that they are reading a PCRE regex before actually reading it.
---
 pkgs/games/steam/chrootenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index d2d9bf3fdb7a..2852f74eae6b 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -181,7 +181,7 @@ in buildFHSUserEnv rec {
     # Workaround for issue #44254 (Steam cannot connect to friends network)
     # https://github.com/NixOS/nixpkgs/issues/44254
     test -z ''${TZ+x} &&
-    new_TZ="$(readlink -f /etc/localtime | grep -o '(?<=/zoneinfo/).*$' -P)" &&
+    new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')" &&
     export TZ="$new_TZ"
 
     export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
