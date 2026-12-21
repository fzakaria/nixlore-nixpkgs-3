From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sabnzbd: fix GHSA-c5x2-896f-g5g8
Date: Mon, 21 Dec 2026 21:07:36 +0000
Message-ID: <605713.patch.315a41f83cad@nixpkgs.nixlore.dev>
In-Reply-To: <605713@nixpkgs.nixlore.dev>
References: <605713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605713/commits/315a41f83caddafbfb1c8883146a93f2761d938e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: sabnzbd 5.2.0 cannot be backported.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../sabnzbd/GHSA-c5x2-896f-g5g8-wizard.patch  | 29 +++++++++++++++++++
 pkgs/by-name/sa/sabnzbd/package.nix           |  7 +++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sa/sabnzbd/GHSA-c5x2-896f-g5g8-wizard.patch

diff --git a/pkgs/by-name/sa/sabnzbd/GHSA-c5x2-896f-g5g8-wizard.patch b/pkgs/by-name/sa/sabnzbd/GHSA-c5x2-896f-g5g8-wizard.patch
new file mode 100644
index 000000000000..23625eab88bc
--- /dev/null
+++ b/pkgs/by-name/sa/sabnzbd/GHSA-c5x2-896f-g5g8-wizard.patch
@@ -0,0 +1,29 @@
+GHSA-c5x2-896f-g5g8: Escape NNTP server messages in the setup wizard
+
+Upstream: https://github.com/sabnzbd/sabnzbd/commit/3376cb5143c418ebc8a4a3eb705d9101a70a2fc1
+
+The server settings page accepts the upstream patch directly. The wizard
+in 5.1.3 still uses $.getJSON and different icon markup. Apply the same
+escaping in its callback before either result is combined with HTML.
+
+--- a/interfaces/wizard/static/javascript/checkserver.js
++++ b/interfaces/wizard/static/javascript/checkserver.js
+@@ -44,15 +44,16 @@ $(document).ready(function() {
+         $('#serverResponse').html(txtChecking);
+         $.getJSON(
+             "../api?mode=config&name=test_server&output=json",
+             $("form").serialize(),
+             function(result) {
++                var message = $('<div>').text(result.value.message).html();
+                 if (result.value.result) {
+-                    r = '<span class="success"><span class="glyphicon glyphicon-ok"></span> ' + result.value.message + '</span>';
++                    r = '<span class="success"><span class="glyphicon glyphicon-ok"></span> ' + message + '</span>';
+                     setTestResult(true);
+                 } else {
+-                    r = '<span class="failed"><span class="glyphicon glyphicon-minus-sign"></span> ' + result.value.message + '</span>';
++                    r = '<span class="failed"><span class="glyphicon glyphicon-minus-sign"></span> ' + message + '</span>';
+                     setTestResult(false);
+                 }
+                 r = r.replace('https://sabnzbd.org/certificate-errors', '<a href="https://sabnzbd.org/certificate-errors" class="failed" target="_blank">https://sabnzbd.org/certificate-errors</a>')
+                 $('#serverResponse').html(r);
+             }
diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index c9612122c01b..e2d161b049d0 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -118,6 +118,13 @@ stdenv.mkDerivation rec {
       excludes = [ "tests/test_postproc.py" ];
       hash = "sha256-jWA80CfC+4svV+2BxdI6sRBGm02PaWfaBXasTR8GZwY=";
     })
+    (fetchpatch {
+      name = "GHSA-c5x2-896f-g5g8.patch";
+      url = "https://github.com/sabnzbd/sabnzbd/commit/3376cb5143c418ebc8a4a3eb705d9101a70a2fc1.patch";
+      includes = [ "interfaces/Config/templates/config_server.tmpl" ];
+      hash = "sha256-DlvMrZPg/+qOCfT1GwQbTE5q02yVLqyTZkLjThknTAo=";
+    })
+    ./GHSA-c5x2-896f-g5g8-wizard.patch
   ];
 
   nativeBuildInputs = [ makeWrapper ];
