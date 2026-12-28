From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-directory-connector-cli: fix missing native module
Date: Mon, 28 Dec 2026 09:27:50 +0000
Message-ID: <608398.patch.9cbd7ec95b86@nixpkgs.nixlore.dev>
In-Reply-To: <608398@nixpkgs.nixlore.dev>
References: <608398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608398/commits/9cbd7ec95b861c94dff657a7c8bc08c424f163f5
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/security/bitwarden-directory-connector/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
index e45235fbd5cd..cea751389061 100644
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ b/pkgs/tools/security/bitwarden-directory-connector/default.nix
@@ -123,6 +123,9 @@ in
     npmBuildScript = "build:cli:prod";
     installPhase = ''
       runHook preInstall
+      (cd native && npm run build:release)
+      install -Dm755 native/dc_native.*.node -t $out/bin
+      rm -rf native/target
 
       mkdir -p $out/libexec/bitwarden-directory-connector
       cp -R build-cli native node_modules $out/libexec/bitwarden-directory-connector
@@ -131,7 +134,7 @@ in
       chmod +x $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
       mkdir -p $out/bin
       ln -s $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js $out/bin/bitwarden-directory-connector-cli
-
+        HOME=$(mktemp -d) ${lib.getExe nodejs_24} $out/bin/bitwarden-directory-connector-cli --help
       runHook postInstall
     '';
   };
