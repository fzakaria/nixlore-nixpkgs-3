From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wikidpad: init at WikidPad-2-3-beta13_01
Date: Mon, 18 Mar 2019 00:37:08 +0000
Message-ID: <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
In-Reply-To: <57835@nixpkgs.nixlore.dev>
References: <57835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57835/commits/b0b48bee54481dd8ff7bdcbf33d330ef4c15a4d1
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/wikidpad/2.3.nix     | 38 +++++++++++++++++++
 .../office/wikidpad/wikidpad_2_3.json         |  6 +++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/office/wikidpad/2.3.nix
 create mode 100644 pkgs/applications/office/wikidpad/wikidpad_2_3.json

diff --git a/pkgs/applications/office/wikidpad/2.3.nix b/pkgs/applications/office/wikidpad/2.3.nix
new file mode 100644
index 000000000000..6af80ce5facb
--- /dev/null
+++ b/pkgs/applications/office/wikidpad/2.3.nix
@@ -0,0 +1,38 @@
+#References
+# http://trac.wikidpad2.webfactional.com/wiki/InstallLinux
+
+{stdenv, lib, fetchFromGitHub, python27, makeWrapper, wrapGAppsHook}:
+let
+  fetchGitHubJSON = file: fetchFromGitHub { inherit (lib.importJSON file) owner repo rev sha256; };
+
+  # example: nix-shell -p nix-prefetch-github --run 'nix-prefetch-github WikidPad WikidPad --rev WikidPad-2-3-beta13_01 > wikidpad_2_3.json' 
+  src = fetchGitHubJSON ./wikidpad_2_3.json;
+  rev = src.rev;
+
+  python = (python27.withPackages (p: with p; [ wxPython ]));
+in
+  stdenv.mkDerivation {
+    name = "wikidpad-${rev}";
+    version = rev;
+
+    buildInputs = [ makeWrapper ];
+
+    phases = [ "installPhase" ];
+
+    installPhase = ''
+      mkdir -p "$out/bin"
+      makeWrapper '${python}/bin/python' "$out/bin/wikidpad" \
+        --run 'cd ${src}' \
+        --run 'unset GDK_PIXBUF_MODULE_FILE' `#temporary workaround for #54278` \
+        --add-flags '${src}/WikidPad.py'
+      '';
+
+    meta = {
+      description = ''
+        wikidPad is a Wiki-like notebook for storing your thoughts, ideas,
+        todo lists, contacts, or anything else you can think of to write down.
+        '';
+      homepage = "http://wikidpad.sourceforge.net/";
+      license = with lib.licenses; [ bsd2 asl20 ];
+      };
+    }
diff --git a/pkgs/applications/office/wikidpad/wikidpad_2_3.json b/pkgs/applications/office/wikidpad/wikidpad_2_3.json
new file mode 100644
index 000000000000..c4ea4680e407
--- /dev/null
+++ b/pkgs/applications/office/wikidpad/wikidpad_2_3.json
@@ -0,0 +1,6 @@
+{
+    "owner": "WikidPad",
+    "repo": "WikidPad",
+    "rev": "WikidPad-2-3-beta13_01",
+    "sha256": "0mh84i38nfmiby4fsxdnb7wkazp9mfy72ja6jcbgn28vi92fdpha"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 997fbd7ed732..85ab8d7b8ec6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20057,6 +20057,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  wikidpad = callPackage ../applications/office/wikidpad/2.3.nix { };
+
   windowlab = callPackage ../applications/window-managers/windowlab { };
 
   windowmaker = callPackage ../applications/window-managers/windowmaker { };
