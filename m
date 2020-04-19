From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] audec: init at 0.2
Date: Sun, 19 Apr 2020 12:03:51 +0000
Message-ID: <85553.patch.e0e6bae04711@nixpkgs.nixlore.dev>
In-Reply-To: <85553@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553/commits/e0e6bae04711fee9835f51427c5ea64c30aefcce
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audec/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/audec/default.nix

diff --git a/pkgs/development/libraries/audec/default.nix b/pkgs/development/libraries/audec/default.nix
new file mode 100644
index 000000000000..cd434646b63c
--- /dev/null
+++ b/pkgs/development/libraries/audec/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, libsndfile, libsamplerate, meson, ninja, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "audec";
+  version = "0.2";
+
+  src = fetchgit {
+    url = "https://git.zrythm.org/git/libaudec";
+    rev = "v${version}";
+    sha256 = "0lfydvs92b0hr72z71ci3yi356rjzi162pgms8dphgg18bz8dazv";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+
+  buildInputs = [
+    libsndfile
+    libsamplerate
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Library for reading and resampling audio files";
+    homepage = "https://git.zrythm.org/cgit/libaudec";
+    license = licenses.agpl3Plus;
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad4bb9f8a97e..4b4e53658e6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11091,6 +11091,8 @@ in
 
   aubio = callPackage ../development/libraries/aubio { };
 
+  audec = callPackage ../development/libraries/audec  { };
+
   audiofile = callPackage ../development/libraries/audiofile {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreServices;
   };
