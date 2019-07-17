From: "Vasiliy Yorkin" <vasiliy.yorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telega-server: init at 0.4.0
Date: Wed, 17 Jul 2019 07:27:13 +0000
Message-ID: <64977.patch.617b64ce76c7@nixpkgs.nixlore.dev>
In-Reply-To: <64977@nixpkgs.nixlore.dev>
References: <64977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64977/commits/617b64ce76c7e903eabaed1d9b0d168ef7a2cea7
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telega-server/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix
new file mode 100644
index 000000000000..57d29f4a402b
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix
@@ -0,0 +1,32 @@
+{ fetchFromGitHub, stdenv, tdlib }:
+
+stdenv.mkDerivation rec {
+  version = "0.4.0";
+  pname = "telega-server";
+
+  src = fetchFromGitHub {
+    owner = "zevlg";
+    repo = "telega.el";
+    rev = version;
+    sha256 = "1a5fxix2zvs461vn6zn36qgpg65bl38gfb3ivr24wmxq1avja5s1";
+  };
+
+  buildInputs = [ tdlib ];
+
+  preBuild = ''
+    cd server
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp telega-server $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Server for GNU Emacs telegram client (unofficial)";
+    homepage = "https://github.com/zevlg/telega.el";
+    license = [ licenses.gpl3 ];
+    platforms = platforms.linux;
+    maintainers = [ maintainers.vyorkin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ee66e0a610e..75802414d68c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20478,6 +20478,8 @@ in
 
   telegram-cli = callPackage ../applications/networking/instant-messengers/telegram/telegram-cli { };
 
+  telega-server = callPackage ../applications/networking/instant-messengers/telegram/telega-server { };
+
   telepathy-gabble = callPackage ../applications/networking/instant-messengers/telepathy/gabble { };
 
   telepathy-haze = callPackage ../applications/networking/instant-messengers/telepathy/haze {};
