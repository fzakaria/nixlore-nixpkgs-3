From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qxmpp: init at 1.1.0
Date: Sat, 07 Dec 2019 17:36:43 +0000
Message-ID: <75165.patch.a8cf395d56b2@nixpkgs.nixlore.dev>
In-Reply-To: <75165@nixpkgs.nixlore.dev>
References: <75165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75165/commits/a8cf395d56b2dee35ab55512dbc3b18d6734ffd9
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qxmpp/default.nix | 25 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/qxmpp/default.nix

diff --git a/pkgs/development/libraries/qxmpp/default.nix b/pkgs/development/libraries/qxmpp/default.nix
new file mode 100644
index 000000000000..edc9e661cf09
--- /dev/null
+++ b/pkgs/development/libraries/qxmpp/default.nix
@@ -0,0 +1,25 @@
+{ mkDerivation, lib, fetchFromGitHub, cmake }:
+
+mkDerivation rec {
+  pname = "qxmpp";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "${pname}-project";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1r6b2hgqd5s8ikc1w6x1a9dih1jkd456s691yjqafsqigcji2bp3";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "Cross-platform C++ XMPP client and server library";
+    homepage = "https://github.com/qxmpp-project/qxmpp";
+    platforms = platforms.linux;
+    license = with licenses; [ lgpl21Plus ];
+    maintainers = with maintainers; [ ajs124 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6fac520b68cc..c167f6638ff0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13763,6 +13763,8 @@ in
 
     qwt = callPackage ../development/libraries/qwt/6.nix { };
 
+    qxmpp = callPackage ../development/libraries/qxmpp { };
+
     telepathy = callPackage ../development/libraries/telepathy/qt { };
 
     vlc = callPackage ../applications/video/vlc {};
