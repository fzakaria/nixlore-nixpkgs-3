From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riot-web: accept conf override as attrset and str
Date: Sun, 01 Mar 2020 18:18:26 +0000
Message-ID: <81452.patch.7d2e1a9b1937@nixpkgs.nixlore.dev>
In-Reply-To: <81452@nixpkgs.nixlore.dev>
References: <81452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81452/commits/7d2e1a9b1937b1d7c23a2f307cf3469f22f2b5c2
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c9e5cca changed the type from str to attrset, which broke some people's config.

GitHub: closes #81416
---
 .../instant-messengers/riot/riot-web.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
index ee86ba658912..0142529f3c46 100644
--- a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
+++ b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
@@ -4,11 +4,13 @@
 # Versions of `riot-web` and `riot-desktop` should be kept in sync.
 
 let
-  noPhoningHome = {
+  privacyOverrides = writeText "riot-config-privacy.json" (builtins.toJSON {
     disable_guests = true; # disable automatic guest account registration at matrix.org
     piwik = false; # disable analytics
-  };
-  configOverrides = writeText "riot-config-overrides.json" (builtins.toJSON (noPhoningHome // conf));
+  });
+  userOverrides = writeText "riot-config-user.json" (
+    with builtins; if isAttrs conf then toJSON conf else conf
+  );
 
 in stdenv.mkDerivation rec {
   pname = "riot-web";
@@ -24,7 +26,12 @@ in stdenv.mkDerivation rec {
 
     mkdir -p $out/
     cp -R . $out/
-    ${jq}/bin/jq -s '.[0] * .[1]' "config.sample.json" "${configOverrides}" > "$out/config.json"
+
+    ${jq}/bin/jq -s '.[0] * .[1] * .[2]' \
+      "config.sample.json" \
+      "${privacyOverrides}" \
+      "${userOverrides}" \
+      > "$out/config.json"
 
     runHook postInstall
   '';
