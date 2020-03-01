From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riot-web: accept conf override as attrset and str
Date: Sun, 01 Mar 2020 22:21:44 +0000
Message-ID: <81470.patch.ad55e6e42729@nixpkgs.nixlore.dev>
In-Reply-To: <81470@nixpkgs.nixlore.dev>
References: <81470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81470/commits/ad55e6e42729b06a01c69bf010b37bd81a84f9d3
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f18d4e3 changed the type from str to attrset, which broke some people's config.

GitHub: closes #81416
---
 .../instant-messengers/riot/riot-web.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
index 3688bb6af75a..4e013fc525da 100644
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
