From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtitles-rs: init at 20180611
Date: Wed, 10 Oct 2018 02:28:28 +0000
Message-ID: <48139.patch.a9ba58f975e1@nixpkgs.nixlore.dev>
In-Reply-To: <48139@nixpkgs.nixlore.dev>
References: <48139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48139/commits/a9ba58f975e1329ee5d515a9c76652724594e99f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tooling to deal with video subtitles.
---
 .../video/subtitles-rs/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/video/subtitles-rs/default.nix

diff --git a/pkgs/applications/video/subtitles-rs/default.nix b/pkgs/applications/video/subtitles-rs/default.nix
new file mode 100644
index 000000000000..d7dab04653f3
--- /dev/null
+++ b/pkgs/applications/video/subtitles-rs/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper }:
+
+rustPlatform.buildRustPackage rec {
+  name = "subtitles-rs";
+  version = "20180611";
+
+  src = fetchFromGitHub {
+    owner = "emk";
+    repo = "subtitles-rs";
+    rev = "83d8a77a095f763e967372aaa00ba5728842eb34";
+    sha256 = "15gba9wdw2lprf00x7wvl7pwjg3sh50yvync0waf9b4945zw3b47";
+  };
+
+  cargoSha256 = "1851zf4pyi2mj4kq3w16abqi9izr6q9vznf4ap4mnfhaaplbc4x0";
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Tools and libraries for manipulating subtitles";
+    homepage = https://github.com/emk/subtitles-rs;
+    license = licenses.cc0;
+    maintainers = [ maintainers.teto ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e78f8d28ea..3a591278ba43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12391,6 +12391,8 @@ with pkgs;
 
   subtitleeditor = callPackage ../applications/video/subtitleeditor { };
 
+  subtitles-rs = callPackage ../applications/video/subtitles-rs { };
+
   suil = callPackage ../development/libraries/audio/suil { };
 
   suil-qt5 = suil.override {
