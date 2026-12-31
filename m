From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: clean up update script
Date: Thu, 31 Dec 2026 16:01:01 +0000
Message-ID: <609876.patch.1ba8c30d84fc@nixpkgs.nixlore.dev>
In-Reply-To: <609876@nixpkgs.nixlore.dev>
References: <609876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609876/commits/1ba8c30d84fc71319e2cc719eb2ccabc6c152b15
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we've been very mildly annoyed for a bit that the update script keeps
tossing tarballs and .gnupg into our nixpkgs checkout when we run it.
while fixing that, we just decided to rewrite the update script as a
whole to be a bit cleaner. hopefully this is an improvement.
---
 pkgs/by-name/to/tor/package.nix |  2 +-
 pkgs/by-name/to/tor/update.nix  | 79 +++++++++++++--------------------
 2 files changed, 32 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 3733df245f03..35437f61d5b7 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
         tor = finalAttrs.finalPackage;
       };
     };
-    updateScript = callPackage ./update.nix { };
+    updateScript = lib.getExe (callPackage ./update.nix { });
     proxyHook = makeSetupHook {
       name = "tor-proxy-hook";
       substitutions = {
diff --git a/pkgs/by-name/to/tor/update.nix b/pkgs/by-name/to/tor/update.nix
index c1eaa3c1c148..e68b9babecd0 100644
--- a/pkgs/by-name/to/tor/update.nix
+++ b/pkgs/by-name/to/tor/update.nix
@@ -1,13 +1,10 @@
 {
   lib,
-  writeScript,
+  writeShellApplication,
   common-updater-scripts,
-  bash,
   coreutils,
   curl,
-  gnugrep,
   gnupg,
-  gnused,
   nix,
 }:
 
@@ -21,53 +18,39 @@ let
     "2133BC600AB133E1D826D173FE43009C4607B1FB" # Nick Mathewson
   ];
 in
+writeShellApplication {
+  name = "update-tor";
+  runtimeInputs = [
+    common-updater-scripts
+    coreutils
+    curl
+    gnupg
+    nix
+  ];
 
-writeScript "update-tor" ''
-  #! ${bash}/bin/bash
-
-  set -eu -o pipefail
-
-  export PATH=${
-    lib.makeBinPath [
-      common-updater-scripts
-      coreutils
-      curl
-      gnugrep
-      gnupg
-      gnused
-      nix
-    ]
-  }
-
-  srcBase=$(curl -L --list-only -- "${downloadPageUrl}" \
-    | grep -Eo 'tor-([[:digit:]]+\.?)+\.tar\.gz' \
-    | sort -Vu \
-    | tail -n1)
-  srcFile=$srcBase
-  srcUrl=${downloadPageUrl}/$srcBase
-
-  srcName=''${srcBase/.tar.gz/}
-  srcVers=(''${srcName//-/ })
-  version=''${srcVers[1]}
-
-  checksumUrl=$srcUrl.sha256sum
-  checksumFile=''${checksumUrl##*/}
-
-  sigUrl=$checksumUrl.asc
-  sigFile=''${sigUrl##*/}
+  text = ''
+    set -eux
 
-  # upstream does not support byte ranges ...
-  [[ -e "$srcFile" ]] || curl -L -o "$srcFile" -- "$srcUrl"
-  [[ -e "$checksumFile" ]] || curl -L -o "$checksumFile" -- "$checksumUrl"
-  [[ -e "$sigFile" ]] || curl -L -o "$sigFile" -- "$sigUrl"
+    HOME=$(mktemp -d)
+    GNUPGHOME=$(mktemp -d)
+    export GNUPGHOME
+    trap 'rm -rf "$HOME" "$GNUPGHOME"' EXIT
 
-  export GNUPGHOME=$PWD/gnupg
-  mkdir -m 700 -p "$GNUPGHOME"
+    version=$(
+      list-directory-versions --pname tor --url "${downloadPageUrl}" --extra-regex '[0-9]+(\.[0-9]+)+' \
+      | sort --version-sort \
+      | tail -n1
+    )
+    baseUrl="${downloadPageUrl}/tor-$version.tar.gz"
 
-  gpg --batch --recv-keys ${lib.concatStringsSep " " (map (x: "'${x}'") signingKeys)}
-  gpg --batch --verify "$sigFile" "$checksumFile"
+    curl -fsS -o "$HOME/sha256sum" "$baseUrl.sha256sum"
+    curl -fsS -o "$HOME/sha256sum.asc" "$baseUrl.sha256sum.asc"
 
-  sha256sum -c "$checksumFile"
+    gpg --batch --recv-keys ${lib.concatStringsSep " " (map (x: "'${x}'") signingKeys)}
+    gpg --batch --verify "$HOME/sha256sum.asc" "$HOME/sha256sum"
 
-  update-source-version tor "$version" "$(cut -d ' ' "$checksumFile")"
-''
+    hexHash=$(cut -d ' ' -f1 "$HOME/sha256sum")
+    sriHash=$(nix hash convert --hash-algo sha256 --from base16 --to sri "$hexHash")
+    update-source-version tor "$version" "$sriHash"
+  '';
+}
