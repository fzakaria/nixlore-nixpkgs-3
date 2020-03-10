From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrgb: init at unstable-2020-03-03
Date: Tue, 10 Mar 2020 18:31:01 +0000
Message-ID: <82269.patch.3ca349bf03ee@nixpkgs.nixlore.dev>
In-Reply-To: <82269@nixpkgs.nixlore.dev>
References: <82269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82269/commits/3ca349bf03ee68caba43e786d46c8572fc72f423
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/openrgb/default.nix | 55 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/misc/openrgb/default.nix

diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
new file mode 100644
index 000000000000..a9d8ded5a5c4
--- /dev/null
+++ b/pkgs/applications/misc/openrgb/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, qmake
+, fetchFromGitHub
+, fetchFromGitLab
+, libusb1 
+, hidapi
+, qt5
+, wrapQtAppsHook
+, makeWrapper
+, hicolor-icon-theme
+, openrazer-daemon
+}:
+stdenv.mkDerivation rec {
+  pname = "openrgb";
+  version = "unstable-${date}";
+
+  date = "2020-03-03";
+
+  src = fetchFromGitHub {
+    owner = "CalcProgrammer1";
+    repo = "OpenRGB";
+    rev = "d7298cafd02232a4da3843a5e6c810cb2ccd99f4";
+    sha256 = "0gjj8z3574dxx41d38khhq91c6g2z5jiws5k9hg0lryks97341ak";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ libusb1 hidapi wrapQtAppsHook ];
+
+  propagatedBuildInputs = [ hicolor-icon-theme openrazer-daemon ];
+
+  nativeBuildInputs = [ qmake makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace OpenRGB.pro \
+      --replace '$$system(git --git-dir $$_PRO_FILE_PWD_/.git --work-tree $$_PRO_FILE_PWD_ rev-parse HEAD)' "${src.rev}" \
+      --replace '$$system(git --git-dir $$_PRO_FILE_PWD_/.git --work-tree $$_PRO_FILE_PWD_ show -s --format=%ci HEAD)' "${date}" \
+      --replace '$$system(git --git-dir $$_PRO_FILE_PWD_/.git --work-tree $$_PRO_FILE_PWD_ rev-parse --abbrev-ref HEAD)' "master"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m755 OpenRGB $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Open source RGB lighting control that doesn't depend on manufacturer software.";
+    maintainers = with maintainers; [ evanjs ];
+    longDescription = ''
+      The goal of this project is to create an easy-to-use open source
+      software program and library for accessing and controlling
+      RGB lights on various PC hardware including motherboards,
+      RAM modules, graphics cards, cooling devices, and peripherals.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d1f57640d54..b43ac873db1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5673,6 +5673,10 @@ in
 
   openobex = callPackage ../tools/bluetooth/openobex { };
 
+  openrgb = callPackage ../applications/misc/openrgb {
+    inherit (qt5) qmake wrapQtAppsHook;
+  };
+
   openresolv = callPackage ../tools/networking/openresolv { };
 
   opensc = callPackage ../tools/security/opensc {
