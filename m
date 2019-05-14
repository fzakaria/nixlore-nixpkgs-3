From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vapoursynthPlugins.bifrost: init at 2.2
Date: Tue, 14 May 2019 23:20:00 +0000
Message-ID: <61524.patch.67761a07f921@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/67761a07f92140b79f5e9cbd7ad2fce776abd632
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/plugins/bifrost/default.nix   | 26 +++++++++++++++++++
 .../libraries/vapoursynth/plugins/default.nix |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/bifrost/default.nix

diff --git a/pkgs/development/libraries/vapoursynth/plugins/bifrost/default.nix b/pkgs/development/libraries/vapoursynth/plugins/bifrost/default.nix
new file mode 100644
index 000000000000..5d9fcd8bd186
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/bifrost/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkg-config, vapoursynth }:
+
+stdenv.mkDerivation rec {
+  pname = "vapoursynth-bifrost";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "dubhater";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0ivmxgqfp9d6axvznkjcckv6ajvs0advx6iisvry52pfc8lprbp8";
+  };
+
+  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
+
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+  buildInputs = [ vapoursynth ];
+
+  meta = with stdenv.lib; {
+    description = "Bifrost (temporal derainbowing) plugin for Vapoursynth";
+    homepage = https://github.com/dubhater/vapoursynth-bifrost;
+    license = licenses.unfree; # no license
+    maintainers = with maintainers; [ tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
index 95787eb4f69a..fff48b6ea81f 100644
--- a/pkgs/development/libraries/vapoursynth/plugins/default.nix
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -5,6 +5,8 @@
 
   beziercurve = pkgs.callPackage ./beziercurve { };
 
+  bifrost = pkgs.callPackage ./bifrost { };
+
   # why ffms2? it's the real name of the library and how it's referred to in vapoursynth
   ffms2 = pkgs.ffms;
 
