From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feedreader: init at 2.0.2
Date: Fri, 02 Jun 2017 07:00:04 +0000
Message-ID: <26319.patch.52ed4d8b0f29@nixpkgs.nixlore.dev>
In-Reply-To: <26319@nixpkgs.nixlore.dev>
References: <26319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26319/commits/52ed4d8b0f292df90cb803528c0cc95a98b2a566
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../newsreaders/feedreader/default.nix        | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 2 files changed, 78 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/newsreaders/feedreader/default.nix

diff --git a/pkgs/applications/networking/newsreaders/feedreader/default.nix b/pkgs/applications/networking/newsreaders/feedreader/default.nix
new file mode 100644
index 000000000000..d5b88ea4df3f
--- /dev/null
+++ b/pkgs/applications/networking/newsreaders/feedreader/default.nix
@@ -0,0 +1,74 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, vala
+, pkgconfig
+, libjson
+, sqlite
+, libsecret
+, libnotify
+, libxml2
+, gettext
+, glib
+, json_glib
+, curl
+, gst_all_1
+, gnome3
+}:
+
+stdenv.mkDerivation rec {
+  name = "feedreader-${version}";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "jangernert";
+    repo = "FeedReader";
+    # When fetchSubmodules=true, rev can't be a tag but must be a commit hash.
+    # See this issue: https://github.com/NixOS/nixpkgs/issues/26302
+    #rev = "v${version}";
+    rev = "c65573befe9faed5bed92359ceaa2cdf033e4e13";
+    sha256 = "1jhhbkgknnv4smj5imvflsk9fmr2kgqgcxr967ih1gq1dyh4pii8";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    cmake
+    vala
+    pkgconfig
+    libjson
+    sqlite
+    libsecret
+    libnotify
+    libxml2
+    gettext
+    curl
+    glib
+    json_glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gnome3.libsoup
+    gnome3.webkitgtk
+    gnome3.rest
+    gnome3.libgee
+    gnome3.gnome_online_accounts
+    gnome3.libpeas
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/gsettings-schemas/$name
+    mv $out/share/glib-2.0 $out/share/gsettings-schemas/$name
+    ${glib.dev}/bin/glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas
+  '';
+
+  meta = with stdenv.lib; {
+    description = "RSS/Atom news feed reader with synchronization";
+    longDescription = ''
+      A modern desktop feed reader combining all the advantages of web based
+      services like synchronisation across all your devices.
+    '';
+    homepage = https://jangernert.github.io/FeedReader/;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 373e2b76c08e..52692278ba07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13353,7 +13353,7 @@ with pkgs;
   clipit = callPackage ../applications/misc/clipit { };
 
   cloud-print-connector = callPackage ../servers/cloud-print-connector { };
-  
+
   cmatrix = callPackage ../applications/misc/cmatrix { };
 
   cmus = callPackage ../applications/audio/cmus {
@@ -13838,6 +13838,8 @@ with pkgs;
 
   fdr = libsForQt5.callPackage ../applications/science/programming/fdr { };
 
+  feedreader = callPackage ../applications/networking/newsreaders/feedreader {};
+
   fehlstart = callPackage ../applications/misc/fehlstart { };
 
   fetchmail = callPackage ../applications/misc/fetchmail { };
@@ -17789,7 +17791,7 @@ with pkgs;
   coqPackages_8_5 = mkCoqPackages_8_5 coqPackages_8_5;
   coqPackages_8_6 = mkCoqPackages_8_6 coqPackages_8_6;
   coqPackages = coqPackages_8_6;
-  
+
   coq_8_4 = coqPackages_8_4.coq;
   coq_8_5 = coqPackages_8_5.coq;
   coq_8_6 = coqPackages_8_6.coq;
