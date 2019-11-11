From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yabai: init at 2.1.2
Date: Mon, 11 Nov 2019 22:57:43 +0000
Message-ID: <73260.patch.073d2cf3eedb@nixpkgs.nixlore.dev>
In-Reply-To: <73260@nixpkgs.nixlore.dev>
References: <73260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73260/commits/073d2cf3eedb3a933491b211af85493390b72f36
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/yabai/default.nix

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
new file mode 100644
index 000000000000..c30b8b33c6b2
--- /dev/null
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub
+, Carbon
+, Cocoa
+, CoreServices
+, IOKit
+, ScriptingBridge
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yabai";
+  version = "2.1.2";
+  src = fetchFromGitHub {
+    owner = "koekeishiya";
+    repo = "yabai";
+    rev = "v${version}";
+    sha256 = "0bfag249kk5k25imwxassz0wp6682gjzkhr38dibbrrqvdwig3pg";
+  };
+
+  buildInputs = [ Carbon Cocoa CoreServices IOKit ScriptingBridge ];
+
+  installPhase = ''
+    install -d $out/bin
+    cp bin/yabai $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A tiling window manager for macOS based on binary space partitioning";
+    homepage = https://github.com/koekeishiya/yabai;
+    platforms = platforms.darwin;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37ee1237d581..ce0fbc2a1d61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -967,6 +967,10 @@ in
     inherit (darwin.apple_sdk.frameworks) Carbon;
   };
 
+  yabai = callPackage ../os-specific/darwin/yabai {
+    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa CoreServices IOKit ScriptingBridge;
+  };
+
   wiiload = callPackage ../development/tools/wiiload { };
 
   xcodeenv = callPackage ../development/mobile/xcodeenv { };
