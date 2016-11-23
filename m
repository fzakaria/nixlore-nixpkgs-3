From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] errbot-plugin-githubhook: init at 2016-09-06
Date: Wed, 23 Nov 2016 17:17:50 +0000
Message-ID: <20659.patch.73a8df654bb0@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/73a8df654bb0d086592bcb3fea3aa6b021a91813
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/errbot/plugins/githubhook.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/networking/errbot/plugins/githubhook.nix

diff --git a/pkgs/applications/networking/errbot/plugins/githubhook.nix b/pkgs/applications/networking/errbot/plugins/githubhook.nix
new file mode 100644
index 000000000000..0ad05de3543d
--- /dev/null
+++ b/pkgs/applications/networking/errbot/plugins/githubhook.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "errbot-plugin-githubhook-${version}";
+  version = "2016-09-06";
+
+  src = fetchFromGitHub {
+    owner = "daenney";
+    repo = "err-githubhook";
+    rev = "3368cfcc2aa21b5b5563cea1cb877702bada3872";
+    sha256 = "0i5z9ilk17xcnmjlpxqfqg57wx8rriqrsp2qd1h9ikbyzhhldf09";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/errbot/plugins/githubhook
+    cp -R githubhook.{plug,py} templates $out/share/errbot/plugins/githubhook
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Webhook endpoint for Errbot as well as a set of commands to configure the routing of messages to chatrooms";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.globin ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3253920760a..62d5b2b18e26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13100,6 +13100,7 @@ in
   errbot = callPackage ../applications/networking/errbot {
     pythonPackages = python3Packages;
   };
+  errbot-plugin-githubhook = callPackage ../applications/networking/errbot/plugins/githubhook.nix { };
   errbot-plugin-xmppbridge = callPackage ../applications/networking/errbot/plugins/xmppbridge.nix { };
 
   espeak-classic = callPackage ../applications/audio/espeak { };
