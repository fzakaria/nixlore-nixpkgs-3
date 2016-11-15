From: "Guillaume Koenig" <guillaume.koenig@scmfrance.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: fix geolocation feature
Date: Tue, 15 Nov 2016 12:51:16 +0000
Message-ID: <20425.patch.e395fb69552e@nixpkgs.nixlore.dev>
In-Reply-To: <20425@nixpkgs.nixlore.dev>
References: <20425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20425/commits/e395fb69552ec1695a94d5410fb5722f2cd3fefe
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox uses a google API to perform geolocation. This API requires a
key which must be given at build time. This commit adds the key from
Ubuntu's firefox sources.
---
 pkgs/applications/networking/browsers/firefox/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index 650f4a3006a2..44a3adc0db4f 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -70,6 +70,7 @@ common = { pname, version, sha512 }: stdenv.mkDerivation rec {
       "--enable-jemalloc"
       "--disable-gconf"
       "--enable-default-toolkit=cairo-gtk2"
+      "--with-google-api-keyfile=ga"
     ]
     ++ lib.optional enableGTK3 "--enable-default-toolkit=cairo-gtk3"
     ++ (if debugBuild then [ "--enable-debug" "--enable-profiling" ]
@@ -85,6 +86,9 @@ common = { pname, version, sha512 }: stdenv.mkDerivation rec {
       configureScript="$(realpath ./configure)"
       mkdir ../objdir
       cd ../objdir
+
+      # Google API key used for geolocation
+      cat >ga <<<"AIzaSyAeBuGRUrxHr4_eHhrCwdkl0G-O4qR5UXs"
     '';
 
   preInstall =
