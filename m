From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tab: init at 7.1
Date: Mon, 02 Sep 2019 20:33:56 +0000
Message-ID: <67965.patch.6a30f0ba66a4@nixpkgs.nixlore.dev>
In-Reply-To: <67965@nixpkgs.nixlore.dev>
References: <67965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67965/commits/6a30f0ba66a449adb5dea52201aa00a3fe8dfcfb
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/tab/default.nix | 33 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/text/tab/default.nix

diff --git a/pkgs/tools/text/tab/default.nix b/pkgs/tools/text/tab/default.nix
new file mode 100644
index 000000000000..1c7dd598ce73
--- /dev/null
+++ b/pkgs/tools/text/tab/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromBitbucket, python2 }:
+
+stdenv.mkDerivation rec {
+  version = "7.1";
+  pname = "tab";
+  name = "${pname}-${version}";
+
+  src = fetchFromBitbucket {
+    owner = "tkatchev";
+    repo = "${pname}";
+    rev = "${version}";
+    sha256 = "049wx24b4v8alhvc05z7snyzaf6fk9w2npc4kklp366yjl1l4qbb";
+  };
+
+  buildInputs = [ python2 ];
+
+  doCheck = true;
+
+  checkPhase = ''make test'';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp tab $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Programming language/shell calculator";
+    homepage    = https://tkatchev.bitbucket.io/tab/;
+    license     = licenses.boost;
+    maintainers = with maintainers; [ mstarzyk ];
+    platforms   = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b574576b135..8c38b2119d92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5543,6 +5543,8 @@ in
   plex = callPackage ../servers/plex { };
   plexRaw = callPackage ../servers/plex/raw.nix { };
 
+  tab = callPackage ../tools/text/tab { };
+
   tautulli = callPackage ../servers/tautulli { python = python2; };
 
   ploticus = callPackage ../tools/graphics/ploticus {
