From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] video-transcoding: init at 0.25.2
Date: Thu, 19 Sep 2019 14:47:05 +0000
Message-ID: <69102.patch.7eab198d73a9@nixpkgs.nixlore.dev>
In-Reply-To: <69102@nixpkgs.nixlore.dev>
References: <69102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69102/commits/7eab198d73a91a44db0d406c7ba01e949a84dde7
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/video-transcoding/Gemfile    |  2 ++
 .../video/video-transcoding/Gemfile.lock      | 13 ++++++++
 .../tools/video/video-transcoding/default.nix | 32 +++++++++++++++++++
 pkgs/tools/video/video-transcoding/gemset.nix | 12 +++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 5 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/video/video-transcoding/Gemfile
 create mode 100644 pkgs/tools/video/video-transcoding/Gemfile.lock
 create mode 100644 pkgs/tools/video/video-transcoding/default.nix
 create mode 100644 pkgs/tools/video/video-transcoding/gemset.nix

diff --git a/pkgs/tools/video/video-transcoding/Gemfile b/pkgs/tools/video/video-transcoding/Gemfile
new file mode 100644
index 000000000000..98e5d10989de
--- /dev/null
+++ b/pkgs/tools/video/video-transcoding/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'video_transcoding'
diff --git a/pkgs/tools/video/video-transcoding/Gemfile.lock b/pkgs/tools/video/video-transcoding/Gemfile.lock
new file mode 100644
index 000000000000..0b014173e38e
--- /dev/null
+++ b/pkgs/tools/video/video-transcoding/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    video_transcoding (0.25.2)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  video_transcoding
+
+BUNDLED WITH
+   1.17.2
diff --git a/pkgs/tools/video/video-transcoding/default.nix b/pkgs/tools/video/video-transcoding/default.nix
new file mode 100644
index 000000000000..fe6212ab81e5
--- /dev/null
+++ b/pkgs/tools/video/video-transcoding/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, bundlerApp, makeWrapper
+, ffmpeg, handbrake, mkvtoolnix-cli, mp4v2
+}:
+
+bundlerApp rec {
+  pname = "video_transcoding";
+  gemdir = ./.;
+  exes = [
+    "convert-video"
+    "detect-crop"
+    "query-handbrake-log"
+    "transcode-video"
+  ];
+
+  buildInputs = [ makeWrapper ];
+  postBuild = ''
+    wrapProgram $out/bin/convert-video --prefix PATH : \
+      ${lib.makeBinPath [ ffmpeg handbrake mkvtoolnix-cli mp4v2 ]}
+    wrapProgram $out/bin/detect-crop --prefix PATH : \
+      ${lib.makeBinPath [ ffmpeg handbrake ]}
+    wrapProgram $out/bin/transcode-video --prefix PATH : \
+      ${lib.makeBinPath [ ffmpeg handbrake mkvtoolnix-cli mp4v2 ]}
+  '';
+
+  meta = with lib; {
+    description = "Tools to transcode, inspect and convert videos";
+    homepage    = https://github.com/donmelton/video_transcoding;
+    license     = licenses.mit;
+    maintainers = [ maintainers.bdesham ];
+    platforms   = platforms.all;
+  };
+}
diff --git a/pkgs/tools/video/video-transcoding/gemset.nix b/pkgs/tools/video/video-transcoding/gemset.nix
new file mode 100644
index 000000000000..a428e4394965
--- /dev/null
+++ b/pkgs/tools/video/video-transcoding/gemset.nix
@@ -0,0 +1,12 @@
+{
+  video_transcoding = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0x964zsa3nvchfcp3n8jbi4mx6vv5zmqb31ksp498c2kqmjc42fb";
+      type = "gem";
+    };
+    version = "0.25.2";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81fae113b0a9..2d0d0cd3d95c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2807,6 +2807,8 @@ in
     inherit (pythonPackages) sphinx;
   };
 
+  video-transcoding = callPackage ../tools/video/video-transcoding { };
+
   wallutils = callPackage ../tools/graphics/wallutils { };
 
   wev = callPackage ../tools/misc/wev { };
