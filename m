From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add alacritty
Date: Wed, 11 Jan 2017 10:22:51 +0000
Message-ID: <21801.patch.4d842c9ec0e2@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801/commits/4d842c9ec0e28b2319b11c50ef09653f88396ff6
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/alacritty/default.nix | 41 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  5 +++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/alacritty/default.nix

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
new file mode 100644
index 000000000000..ec312eda8dea
--- /dev/null
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, rustPlatform, cmake, gcc, pkgconfig,
+  freetype, expat, gperf, libX11, libXcursor, libXxf86vm, libXi }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "alacritty-unstable-${version}";
+  version = "2017-01-07";
+
+  depsSha256 = "138bfnrg3j49vl6j2daf1jyyng5r6d088qhsqikhyyqzjx1ih0v2";
+
+  src = fetchFromGitHub {
+    owner = "jwilm";
+    repo = "alacritty";
+    rev = "f4b10a1dbb991861a84c5085a0ee4384d2377448";
+    sha256 = "044l5s1w2g5krngr1v4lfxv7smh6wzy9zrabnihnpf1bsg6q73nb";
+  };
+
+  nativeBuildInputs = [
+    cmake gcc pkgconfig freetype expat gperf
+    libX11 libXcursor libXxf86vm libXi
+  ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "GPU accelerated terminal emulator";
+    longDescription = ''
+      Alacritty is focused on simplicity and performance.
+      The performance goal means it should be faster than any
+      other terminal emulator available. The simplicity goal
+      means that it doesn't have many features like tabs or
+      scroll back as in other terminals. Instead, it is
+      expected that users of Alacritty make use of a terminal
+      multiplexer such as tmux.
+    '';
+    homepage = https://github.com/jwilm/alacritty;
+    license = licenses.asl20;
+    maintainer = [ maintainers.exi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e5729fe04f4..6a176678b49e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -393,6 +393,11 @@ in
 
   albert = qt5.callPackage ../applications/misc/albert {};
 
+  alacritty = callPackage ../applications/misc/alacritty {
+    inherit (xorg) libXcursor libXxf86vm libXi;
+    rustPlatform = (makeRustPlatform rustNightly);
+  };
+
   amazon-glacier-cmd-interface = callPackage ../tools/backup/amazon-glacier-cmd-interface { };
 
   ammonite-repl = callPackage ../development/tools/ammonite {};
