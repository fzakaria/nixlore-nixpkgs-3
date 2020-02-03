From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdl_dump: init at unstable-2019-12-25
Date: Mon, 03 Feb 2020 20:59:43 +0000
Message-ID: <79182.patch.e38c1fc95e84@nixpkgs.nixlore.dev>
In-Reply-To: <79182@nixpkgs.nixlore.dev>
References: <79182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79182/commits/e38c1fc95e8487d2514fe442c50a2fffa2844fc8
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hdl_dump/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/games/hdl_dump/default.nix

diff --git a/pkgs/games/hdl_dump/default.nix b/pkgs/games/hdl_dump/default.nix
new file mode 100644
index 000000000000..ec7775b41e25
--- /dev/null
+++ b/pkgs/games/hdl_dump/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  version = "unstable-2019-12-25";
+  pname = "hdl_dump";
+
+  src = fetchFromGitHub {
+    owner = "AKuHAK";
+    repo = "hdl-dump";
+    rev = "299aec48c5fffe31b0dc3a35d490eeacac3bd066";
+    sha256 = "18pahyf4c823g4ar6kmz5m8wfkf9gc5lgciqh14ni8qmkb3mc0gg";
+  };
+
+  installPhase = ''
+    install -Dm755 hdl_dump -t $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "PlayStation 2 HDLoader image dump/install utility";
+    platforms = platforms.linux;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ genesis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2feb885ba5dd..83643853812e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4009,6 +4009,8 @@ in
     javac = jdk;
   };
 
+  hdl_dump = callPackage ../games/hdl_dump { };
+
   hecate = callPackage ../applications/editors/hecate { };
 
   heaptrack = libsForQt5.callPackage ../development/tools/profiling/heaptrack {};
