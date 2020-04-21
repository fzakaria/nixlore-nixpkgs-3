From: "B. Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] timg: init at 2020-04-09
Date: Tue, 21 Apr 2020 17:03:43 +0000
Message-ID: <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
In-Reply-To: <85697@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697/commits/f55c65a08da77ba00d1d9f3766e26597e10330e4
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/timg/default.nix | 34 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/timg/default.nix

diff --git a/pkgs/tools/misc/timg/default.nix b/pkgs/tools/misc/timg/default.nix
new file mode 100644
index 000000000000..195a24ab9997
--- /dev/null
+++ b/pkgs/tools/misc/timg/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, pkgs, fetchFromGitHub }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "timg-${version}";
+  version = "2018-04-22";
+
+  src = fetchFromGitHub {
+    owner = "hzeller";
+    repo = "timg";
+    rev = "4a300cfe9c159ffb5d357b41b3c69c57219da9e8";
+    sha256 = "0vx4i1ibgc0rmjdb607qbdbwxz9m89vam3hgzz2kvji1zl4b90ns";
+  };
+
+  nativeBuildInputs = with pkgs; [gnumake];
+  buildInputs = with pkgs; [libwebp graphicsmagick];
+
+  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
+
+  buildPhase = ''make -C src'';
+  installPhase = ''
+    mkdir -p "$out/bin/"
+    cp -a src/timg "$out/bin/timg"
+  '';
+
+  meta = {
+    license = licenses.gpl2;
+    homepage = "https://github.com/hzeller/timg";
+    description = "A viewer that uses 24-Bit color capabilities and 1x2 unicode character blocks to display images in the terminal.";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8344ae403194..763e52439179 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22815,6 +22815,8 @@ in
 
   timewarrior = callPackage ../applications/misc/timewarrior { };
 
+  timg = callPackage ../tools/misc/timg { };
+
   timidity = callPackage ../tools/misc/timidity { };
 
   tint2 = callPackage ../applications/misc/tint2 { };
