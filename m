From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srcpy: init at XX
Date: Tue, 28 Jan 2020 01:06:09 +0000
Message-ID: <78650.patch.81449b90a62e@nixpkgs.nixlore.dev>
In-Reply-To: <78650@nixpkgs.nixlore.dev>
References: <78650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78650/commits/81449b90a62e49f5fd66630848b0d082ad91a7ed
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/srcpy/default.nix | 37 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/srcpy/default.nix

diff --git a/pkgs/applications/misc/srcpy/default.nix b/pkgs/applications/misc/srcpy/default.nix
new file mode 100644
index 000000000000..b4114bc6234c
--- /dev/null
+++ b/pkgs/applications/misc/srcpy/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, fetchFromGitHub
+, meson
+, pkgconfig
+, ninja
+, ffmpeg
+, SDL2
+, android-studio
+, jdk8
+, gradle
+}:
+
+stdenv.mkDerivation rec {
+  name = "srcpy";
+  version = "1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "Genymobile";
+    repo = name;
+    rev = "v${version}";
+    sha256 = "16zi0d2jjm2nlrwkwvsxzfpgy45ami45wfh67wq7na2h2ywfmgcp";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    android-studio
+    jdk8
+    gradle
+  ];
+
+  buildInputs = [
+    ffmpeg
+    SDL2
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aedba5c21b7b..1b0eeee62a5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6553,6 +6553,8 @@ in
 
   srcml = callPackage ../applications/version-management/srcml { };
 
+  srcpy = callPackage ../applications/misc/srcpy { };
+
   srt-to-vtt-cl = callPackage ../tools/cd-dvd/srt-to-vtt-cl { };
 
   sourcehut = callPackage ../applications/version-management/sourcehut { };
