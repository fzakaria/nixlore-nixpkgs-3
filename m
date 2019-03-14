From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] virtboard: init at unstable-2019-02-22
Date: Thu, 14 Mar 2019 01:00:57 +0000
Message-ID: <57614.patch.4bc5288ac9f6@nixpkgs.nixlore.dev>
In-Reply-To: <57614@nixpkgs.nixlore.dev>
References: <57614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57614/commits/4bc5288ac9f6d99ca595433fcaf9fa4ca9fbe5a5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/virtboard/default.nix | 50 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/misc/virtboard/default.nix

diff --git a/pkgs/applications/misc/virtboard/default.nix b/pkgs/applications/misc/virtboard/default.nix
new file mode 100644
index 000000000000..0e9e5197ab5c
--- /dev/null
+++ b/pkgs/applications/misc/virtboard/default.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkgconfig
+, wrapGAppsHook
+, pixman
+, libxkbcommon
+, libpng
+, wayland
+, wayland-protocols
+, cairo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "virtboard";
+  version = "unstable-2019-02-22";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "f36cc2051c878652aa6c5a8e5aa03cc2e1509baf";
+    sha256 = "0qdfmvq1nsfh2kilvasq9x0cqdm4w09pqpbf3p52k4yqyk4fk5kx";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    pixman
+    libxkbcommon
+    libpng
+    wayland
+    wayland-protocols
+    cairo
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A basic keyboard, blazing the path of modern Wayland keyboards";
+    homepage = https://source.puri.sm/Librem5/virtboard;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9581d8a85757..08cd42623ee8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1834,6 +1834,8 @@ in
 
   onboard = callPackage ../applications/misc/onboard { };
 
+  virtboard = callPackage ../applications/misc/virtboard { };
+
   xkbd = callPackage ../applications/misc/xkbd { };
 
   optar = callPackage ../tools/graphics/optar {};
