From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gutenberg: init at v0.2.1
Date: Mon, 23 Oct 2017 20:05:19 +0000
Message-ID: <30737.patch.c599665e2228@nixpkgs.nixlore.dev>
In-Reply-To: <30737@nixpkgs.nixlore.dev>
References: <30737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30737/commits/c599665e222810b19977a5c282dbc47cf2e1c8b8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gutenberg/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/gutenberg/default.nix

diff --git a/pkgs/applications/misc/gutenberg/default.nix b/pkgs/applications/misc/gutenberg/default.nix
new file mode 100644
index 000000000000..53bd9fcc8e32
--- /dev/null
+++ b/pkgs/applications/misc/gutenberg/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, rustPlatform, cmake }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "gutenberg-${version}";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Keats";
+    repo = "gutenberg";
+    rev = "v${version}";
+    sha256 = "0mc9wxwv8lk4l2yghqfvgv25bb2mly7dllfm31gm94kpmm4kkh8k";
+  };
+
+  cargoSha256 = "0mjxyfx923ynxjanc3qp24w7rg44gk2z4fnfwzkqza40r02nfwnf";
+
+  buildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    description = "An opinionated static site generator with everything built-in";
+    homepage = https://www.getgutenberg.io/;
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74ef6e0f3f29..93e6ebe05cda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14966,6 +14966,8 @@ with pkgs;
 
   gv = callPackage ../applications/misc/gv { };
 
+  gutenberg = callPackage ../applications/misc/gutenberg { };
+
   guvcview = callPackage ../os-specific/linux/guvcview {
     pulseaudioSupport = config.pulseaudio or true;
     ffmpeg = ffmpeg_2;
