From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] fetchurl: Always use curl for build platform
Date: Sat, 28 Oct 2017 00:07:16 +0000
Message-ID: <30882.patch.55a8ddd7ba1a@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/55a8ddd7ba1a9bddfdf575a524a9a5c54f361850
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh  | 2 +-
 pkgs/build-support/fetchurl/default.nix | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 7c2bdf260b4e..d93e07db540f 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -7,7 +7,7 @@ source $mirrorsFile
 # servers to need them during redirects, and work on SSL without a
 # certificate (this isn't a security problem because we check the
 # cryptographic hash of the output anyway).
-curl="curl \
+curl="$CURL \
  --location --max-redirs 20 \
  --retry 3 \
  --disable-epsv \
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 0bf529caa75e..fb9e07fffc61 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -133,6 +133,8 @@ stdenvNoCC.mkDerivation {
 
   inherit curlOpts showURLs mirrorsFile postFetch downloadToTemp executable;
 
+  CURL = "${(stdenvNoCC.lib.getBin curl).outPath}/bin/curl";
+
   impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
 
   # Doing the download on a remote machine just duplicates network
