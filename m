From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] sabnzbd: fix GHSA-rpwc-qfxm-7h2v
Date: Mon, 21 Dec 2026 21:07:31 +0000
Message-ID: <605713.patch.1b6c2f3fd0ca@nixpkgs.nixlore.dev>
In-Reply-To: <605713@nixpkgs.nixlore.dev>
References: <605713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605713/commits/1b6c2f3fd0ca1bc6f3e4b22075eaf42dfd779f0d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: sabnzbd 5.2.0 cannot be backported.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../GHSA-rpwc-qfxm-7h2v-script-log.patch      | 39 +++++++++++++++++++
 pkgs/by-name/sa/sabnzbd/package.nix           | 10 +++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sa/sabnzbd/GHSA-rpwc-qfxm-7h2v-script-log.patch

diff --git a/pkgs/by-name/sa/sabnzbd/GHSA-rpwc-qfxm-7h2v-script-log.patch b/pkgs/by-name/sa/sabnzbd/GHSA-rpwc-qfxm-7h2v-script-log.patch
new file mode 100644
index 000000000000..c365b9d55374
--- /dev/null
+++ b/pkgs/by-name/sa/sabnzbd/GHSA-rpwc-qfxm-7h2v-script-log.patch
@@ -0,0 +1,39 @@
+GHSA-rpwc-qfxm-7h2v: Preserve the script log link in download history
+
+Upstream: https://github.com/sabnzbd/sabnzbd/commit/34070d6fce650111210b27230c0cdfea59f4628f
+
+5.1 stores the "More" link in the last line of script output. The 5.1.x
+XSS fix escapes that link along with the output. Upstream moved the link
+into the UI and migrated existing history entries.
+
+Keep the 5.1 database and script log endpoint. Recognize the old link
+only to strip it, escape the remaining text and build a fresh link from
+the current job ID. Never reuse the URL or markup from the stored line.
+
+--- a/interfaces/Glitter/templates/static/javascripts/knockout-extensions.js
++++ b/interfaces/Glitter/templates/static/javascripts/knockout-extensions.js
+@@ -16,14 +16,22 @@
+         });
+     }
+ };
+ ko.bindingHandlers.longText = {
+-    update: function(element, valueAccessor, allBindingsAccessor) {
++    update: function(element, valueAccessor, allBindingsAccessor, viewModel, bindingContext) {
+         // Input is an array
+         var value = ko.utils.unwrapObservable(valueAccessor())
+
+         // Escape HTML in the source lines (the markup below is added afterwards)
+-        value = value.map(convertHTMLtoText)
++        value = value.map(function(line) {
++            var link = / <a href="\.\/scriptlog\?name=[^"]*">[^<]*<\/a>$/
++            if (allBindingsAccessor.get('longTextType') !== 'Script' || !link.test(line)) {
++                return convertHTMLtoText(line)
++            }
++            var href = './scriptlog?name=' + encodeURIComponent(bindingContext.$parent.id)
++            var more = $('<a>').attr('href', href).text('(' + glitterTranslate.moreText + ')')
++            return convertHTMLtoText(line.replace(link, '')) + ' ' + more.prop('outerHTML')
++        })
+
+         // Any <br>'s?
+         var outputText = '';
+         if(value.length > 4) {
diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 4f3d55d93fab..c7e2f6d01caf 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   coreutils,
   fetchFromGitHub,
+  fetchpatch,
   fetchPypi,
   python3,
   par2cmdline-turbo,
@@ -86,6 +87,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ya7AagLwupKmkeOWPbsQB/lWyl/7egTGbcxXqM5yY54=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "GHSA-rpwc-qfxm-7h2v.patch";
+      url = "https://github.com/sabnzbd/sabnzbd/commit/58c98ff93a3a84e89fcefbe3c48db52bc2b38332.patch";
+      hash = "sha256-y/bnfI0qibhaK3We44QRIf0HEA78Ko2s+BwHud3mB+A=";
+    })
+    ./GHSA-rpwc-qfxm-7h2v-script-log.patch
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ pythonEnv ];
 
