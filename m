From: "Chris Darnell" <chris@cedeel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxhkd-git: init at revision from 2016-08-29
Date: Sat, 08 Oct 2016 04:22:27 +0000
Message-ID: <19349.patch.e74ef6ecd3fc@nixpkgs.nixlore.dev>
In-Reply-To: <19349@nixpkgs.nixlore.dev>
References: <19349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19349/commits/e74ef6ecd3fc34981d001373781961706bd84a0c
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/sxhkd/git.nix             | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/window-managers/sxhkd/git.nix

diff --git a/pkgs/applications/window-managers/sxhkd/git.nix b/pkgs/applications/window-managers/sxhkd/git.nix
new file mode 100644
index 000000000000..d7530eb730c6
--- /dev/null
+++ b/pkgs/applications/window-managers/sxhkd/git.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, asciidoc, libxcb, xcbutil, xcbutilkeysyms, xcbutilwm }:
+
+stdenv.mkDerivation rec {
+  name = "sxhkd-git-2016-08-29";
+
+  src = fetchFromGitHub {
+    owner  = "baskerville";
+    repo   = "sxhkd";
+    rev    = "69b6acc7831bd333b39286c37188e5638ad0de27";
+    sha256 = "11i451hz0icsbxnvbq2bdl6r5kacxf6ps0yvi9ix3vkpxn4zcanh";
+  };
+
+  buildInputs = [ asciidoc libxcb xcbutil xcbutilkeysyms xcbutilwm ];
+
+  makeFlags = ''PREFIX=$(out)'';
+
+  meta = {
+    description = "Simple X hotkey daemon (git version)";
+    homepage = http://github.com/baskerville/sxhkd/;
+    license = stdenv.lib.licenses.bsd2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
+{
+  "url": "https://github.com/baskerville/sxhkd",
+  "date": "2016-08-29T20:45:21+02:00",
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12ee76319d2e..66d710fcea41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13774,6 +13774,8 @@ in
 
   sxhkd = callPackage ../applications/window-managers/sxhkd { };
 
+  sxhkd-git = callPackage ../applications/window-managers/sxhkd/git.nix { };
+
   mpop = callPackage ../applications/networking/mpop {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
