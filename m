From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vstsdk: init at 3.6.5
Date: Tue, 22 Sep 2015 22:01:28 +0000
Message-ID: <10006.patch.0b1b0ab7edaa@nixpkgs.nixlore.dev>
In-Reply-To: <10006@nixpkgs.nixlore.dev>
References: <10006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10006/commits/0b1b0ab7edaa20e5d3ab4e82c482b419c33bdfed
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/steinberg/vstsdk.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/libraries/steinberg/vstsdk.nix

diff --git a/pkgs/development/libraries/steinberg/vstsdk.nix b/pkgs/development/libraries/steinberg/vstsdk.nix
new file mode 100644
index 000000000000..8befaf24b4e6
--- /dev/null
+++ b/pkgs/development/libraries/steinberg/vstsdk.nix
@@ -0,0 +1,10 @@
+{ requireFile, fetchzip }:
+
+fetchzip {
+  name = "vstsdk-3.6.5";
+  url = "file://" + requireFile {
+    url = http://www.steinberg.net/sdk_downloads/vstsdk365_28_08_2015_build_66.zip;
+    sha256 = "18jd2s31hgbgv3765xl9zmljlikryd0104m34qkpc1jmlxzaclac";
+  };
+  sha256 = "1vgwdplb1jsa4y4azdc93h3prs2jpqpbw2vzvv105amdizvq0f13";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5010d985b165..e33bfa9dd17f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9249,6 +9249,8 @@ let
 
   vsftpd = callPackage ../servers/ftp/vsftpd { };
 
+  vstsdk = callPackage ../development/libraries/steinberg/vstsdk.nix { };
+
   winstone = callPackage ../servers/http/winstone { };
 
   xinetd = callPackage ../servers/xinetd { };
