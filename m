From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kaidan: init at 0.4.1
Date: Sat, 07 Dec 2019 17:36:44 +0000
Message-ID: <75165.patch.adc83657ec2a@nixpkgs.nixlore.dev>
In-Reply-To: <75165@nixpkgs.nixlore.dev>
References: <75165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75165/commits/adc83657ec2ad3a071932edad98fbae717d6f718
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/kaidan/default.nix     | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/kaidan/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/kaidan/default.nix b/pkgs/applications/networking/instant-messengers/kaidan/default.nix
new file mode 100644
index 000000000000..7569ac5b5695
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/kaidan/default.nix
@@ -0,0 +1,37 @@
+{ mkDerivation, lib, fetchFromGitLab, extra-cmake-modules
+, kirigami2
+, knotifications
+, qtquickcontrols2
+, qxmpp }:
+
+mkDerivation rec {
+  pname = "kaidan";
+  version = "0.4.1";
+
+  src = fetchFromGitLab {
+    owner = "kde";
+    repo = pname;
+    domain = "invent.kde.org";
+    rev = "v${version}";
+    sha256 = "07ymypcs4whqx8c3s24rha4fkkddnfiqgli5irfkla09ifd12zfz";
+  };
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+
+  propagatedBuildInputs = [
+    kirigami2
+    knotifications
+    qtquickcontrols2
+    qxmpp
+  ];
+
+  meta = with lib; {
+    description = "Simple and user-friendly Jabber/XMPP client for every device and platform";
+    homepage = "https://invent.kde.org/kde/kaidan/";
+    platforms = platforms.linux;
+    license = with licenses; [ gpl3Plus mit asl20 ];
+    maintainers = with maintainers; [ ajs124 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c167f6638ff0..452d874f9e64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19611,6 +19611,8 @@ in
 
   okteta = libsForQt5.callPackage ../applications/editors/okteta { };
 
+  kaidan = libsForQt5.callPackage ../applications/networking/instant-messengers/kaidan { };
+
   kdeconnect = libsForQt5.callPackage ../applications/misc/kdeconnect { };
 
   kdecoration-viewer = libsForQt5.callPackage ../tools/misc/kdecoration-viewer { };
