From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] sbt-extras: modernize
Date: Mon, 21 Dec 2026 07:47:46 +0000
Message-ID: <605373.patch.724926d0400a@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/724926d0400a9501348739292ada168a2ec9dfb5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sb/sbt-extras/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index 296c36bbfee1..7b445887ac2a 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -16,7 +16,7 @@
   gnused,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sbt-extras";
   rev = "aefe8ae5982ad5b4aee01fd11bc8c021b7888c1e";
   version = "2026-05-04";
@@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dwijnand";
     repo = "sbt-extras";
-    inherit rev;
-    sha256 = "yJZ509OU7bZzG22BxEt3bs71Vlhz+9oOi13RWVhqE2M=";
+    inherit (finalAttrs) rev;
+    hash = "sha256-yJZ509OU7bZzG22BxEt3bs71Vlhz+9oOi13RWVhqE2M=";
   };
 
   dontBuild = true;
@@ -71,14 +71,14 @@ stdenv.mkDerivation rec {
          gnused
        ]
      }
-    oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
+    oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${finalAttrs.pname}" | tr -d '"')"
      latestSha="$(curl -L -s https://api.github.com/repos/paulp/sbt-extras/commits\?sha\=master\&since\=$oldVersion | jq -r '.[0].sha')"
     if [ ! "null" = "$latestSha" ]; then
        latestDate="$(curl -L -s https://api.github.com/repos/paulp/sbt-extras/commits/$latestSha | jq '.commit.committer.date' | sed 's|"\(.*\)T.*|\1|g')"
-       update-source-version ${pname} "$latestSha" --version-key=rev
-       update-source-version ${pname} "$latestDate" --ignore-same-hash
+       update-source-version ${finalAttrs.pname} "$latestSha" --version-key=rev
+       update-source-version ${finalAttrs.pname} "$latestDate" --ignore-same-hash
      else
-       echo "${pname} is already up-to-date"
+       echo "${finalAttrs.pname} is already up-to-date"
      fi
   '';
 
@@ -92,4 +92,4 @@ stdenv.mkDerivation rec {
     mainProgram = "sbt";
     platforms = lib.platforms.unix;
   };
-}
+})
