From: "Massimo Redaelli" <m.redaelli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontin, fontinsans: init
Date: Wed, 27 Jun 2018 20:29:16 +0000
Message-ID: <42675.patch.1f07872f774d@nixpkgs.nixlore.dev>
In-Reply-To: <42675@nixpkgs.nixlore.dev>
References: <42675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42675/commits/1f07872f774d3436559d16344e58b7022e91a890
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  5 +++++
 pkgs/data/fonts/fontin-sans/default.nix | 24 ++++++++++++++++++++++++
 pkgs/data/fonts/fontin/default.nix      | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 ++++
 4 files changed, 57 insertions(+)
 create mode 100644 pkgs/data/fonts/fontin-sans/default.nix
 create mode 100644 pkgs/data/fonts/fontin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5d485bbee473..95c2e7b7820f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2651,6 +2651,11 @@
     github = "fstamour";
     name = "Francis St-Amour";
   };
+  mredaelli = {
+    email = "m.redaelli@gmail.com";
+    github = "mredaelli";
+    name = "Massimo Redaelli";
+  };
   mrkkrp = {
     email = "markkarpov92@gmail.com";
     github = "mrkkrp";
diff --git a/pkgs/data/fonts/fontin-sans/default.nix b/pkgs/data/fonts/fontin-sans/default.nix
new file mode 100644
index 000000000000..fac3eb71a4a1
--- /dev/null
+++ b/pkgs/data/fonts/fontin-sans/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchzip }:
+fetchzip rec {
+  name = "fontin-sans";
+
+  url = http://www.exljbris.com/dl/FontinSans_49.zip;
+
+  postFetch = ''
+    mkdir -p $out/share/fonts
+    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
+  '';
+
+  sha256 = "04q01kqx9jq7snjfgd4x4dbr3ff756x5zwwn5ls69d8gsfzfmb6n";
+
+  meta = with stdenv.lib; {
+    homepage = https://www.exljbris.com/fontinsans.html;
+    description = "The Fontin Sans free font";
+    longDescription = ''
+      This font is a suitable sans companion of Fontin. With a nice classical appearance it will be a perfect match.
+    '';
+    license = https://www.exljbris.com/eula.html;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/data/fonts/fontin/default.nix b/pkgs/data/fonts/fontin/default.nix
new file mode 100644
index 000000000000..f3b91cf3ddda
--- /dev/null
+++ b/pkgs/data/fonts/fontin/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchzip }:
+fetchzip rec {
+  name = "fontin";
+
+  url = http://www.exljbris.com/dl/fontin_pc.zip;
+
+  postFetch = ''
+    mkdir -p $out/share/fonts
+    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
+  '';
+
+  sha256 = "1aizmyl62j0cncwp783ka1jlmk9g8jkwaxsg1564rx1i6zybbp4p";
+
+  meta = with stdenv.lib; {
+    homepage = https://www.exljbris.com/fontin.html;
+    description = "The Fontin free font";
+    longDescription = ''
+      This is designed to be used at small sizes. It's available in Roman, italic, bold & small caps. The color is darkish, the spacing loose and the x-height tall.
+    '';
+    license = https://www.exljbris.com/eula.html;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 507f3ee5d845..277475c67631 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14568,6 +14568,10 @@ with pkgs;
 
   freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
 
+  fontin = callPackage ../data/fonts/fontin { };
+
+  fontin-sans = callPackage ../data/fonts/fontin-sans { };
+
   font-droid = callPackage ../data/fonts/droid { };
 
   freepats = callPackage ../data/misc/freepats { };
