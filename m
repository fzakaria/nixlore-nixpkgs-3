From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] peertube: Remove light "fix" because it does not work
Date: Fri, 03 Apr 2020 13:52:37 +0000
Message-ID: <84189.patch.b18258f961e2@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/b18258f961e2b21c13fcc0f6b5f0a088ba3d2589
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 3f74e5f9b498..bc6a072b5170 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -20,21 +20,10 @@ let
   patchedSource = stdenv.mkDerivation (source // rec {
     phases = [ "unpackPhase" "patchPhase" "installPhase" ];
     patches = [ ./yarn_fix_http_node.patch ] ++ lib.optionals ldap [ ./ldap.patch ] ++ lib.optionals sendmail [ ./sendmail.patch ];
-    installPhase = let
-      # Peertube supports several languages, but they take a very long
-      # time to build. The build script accepts --light which builds
-      # only English, and --light-fr which only builds English + French.
-      # This small hack permits to builds only English + A chosen
-      # language depending on the value of "light"
-      # Default (null) is to build every language
-      lightFix = if light == true || light == null then "" else ''
-        sed -i -e "s/fr-FR/${light}/g" -e "s/--light-fr/--light-language/" $out/scripts/build/client.sh
-      '';
-    in ''
+    installPhase = ''
       mkdir $out
       cp -a . $out/
-      ${lightFix}
-      '';
+    '';
   });
   serverPatchedPackage = runCommand "server-package" {} ''
     mkdir -p $out
