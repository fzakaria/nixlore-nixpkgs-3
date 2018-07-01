From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: shorten launch time marginally if an instance is already running
Date: Sun, 01 Jul 2018 15:20:17 +0000
Message-ID: <42839.patch.e67ed6c81190@nixpkgs.nixlore.dev>
In-Reply-To: <42839@nixpkgs.nixlore.dev>
References: <42839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42839/commits/e67ed6c81190762add5601da3b689a217558304a
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/qutebrowser/default.nix          | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index c2f27a0f7fc3..a7db6d944b51 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -1,10 +1,12 @@
 { stdenv, lib, fetchurl, fetchzip, python3Packages
 , makeWrapper, wrapGAppsHook, qtbase, glib-networking
 , asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2
-, libxslt, gst_all_1 ? null
-, withPdfReader        ? true
-, withMediaPlayback    ? true
-, withWebEngineDefault ? true
+, libxslt, socat
+, gst_all_1             ? null
+, withPdfReader         ? true
+, withMediaPlayback     ? true
+, withWebEngineDefault  ? true
+, withSocatTrick        ? false
 }:
 
 assert withMediaPlayback -> gst_all_1 != null;
@@ -84,8 +86,16 @@ in python3Packages.buildPythonApplication rec {
       scripts/{importer.py,dictcli.py,keytester.py,open_url_in_instance.sh,utils.py}
   '';
 
-  postFixup = lib.optionalString (! withWebEngineDefault) ''
-    wrapProgram $out/bin/qutebrowser --add-flags "--backend webkit"
+  # https://github.com/qutebrowser/qutebrowser/blob/master/scripts/open_url_in_instance.sh
+  postFixup = lib.optionalString (withSocatTrick || !withWebEngineDefault) ''
+      cat > tmp <<- EOF
+      ipc="\$XDG_RUNTIME_DIR/qutebrowser/ipc-\$(echo -n "\$USER" | md5sum | cut -d' ' -f1)"
+      msg="{\"args\": [\"\$@\"], \"target_arg\": null, \"protocol_version\": 1, \"cwd\": \"\$PWD\"}"
+      [[ "\$@" =~ ^-.* ]] || { ${socat}/bin/socat - UNIX-CONNECT:"\$ipc" 2>/dev/null <<< "\$msg" && exit; }
+      EOF
+      wrapProgram $out/bin/qutebrowser \
+          ${lib.optionalString (!withWebEngineDefault) "--add-flags '--backend webkit'"} \
+          ${lib.optionalString withSocatTrick "--run \"$(cat tmp)\""}
   '';
 
   meta = {
