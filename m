From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calls: init at unstable-2019-01-31
Date: Thu, 14 Mar 2019 01:00:56 +0000
Message-ID: <57614.patch.3ab257b170da@nixpkgs.nixlore.dev>
In-Reply-To: <57614@nixpkgs.nixlore.dev>
References: <57614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57614/commits/3ab257b170da2892bd4448100c7c8cf1a472ef04
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/calls/default.nix | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/networking/calls/default.nix

diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
new file mode 100644
index 000000000000..44ac5a7cf519
--- /dev/null
+++ b/pkgs/applications/networking/calls/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkgconfig
+, desktop-file-utils
+, appstream-glib
+, libxml2
+, wrapGAppsHook
+, libhandy
+, glib
+, gtk3
+, gsound
+, libpeas
+, modemmanager
+, dbus
+, xvfb_run
+}:
+
+stdenv.mkDerivation rec {
+  pname = "calls";
+  version = "unstable-2019-01-31";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "ee126b3660c8c44dcb67c695d0c7911160995971";
+    sha256 = "1qwyqs5psnr5jgllsbkayy1ik24nv7b8if26b9440qv2h6kc9gd7";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    desktop-file-utils
+    appstream-glib
+    libxml2
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    libhandy
+    glib
+    gtk3
+    gsound
+    libpeas
+    modemmanager
+  ];
+
+  checkInputs = [
+    dbus
+    xvfb_run
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    export NO_AT_BRIDGE=1
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+      meson test --print-errorlogs
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A phone dialer and call handler";
+    homepage = https://source.puri.sm/Librem5/calls;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6771839b849..9581d8a85757 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17438,6 +17438,8 @@ in
     poppler = poppler_0_61;
   };
 
+  calls = callPackage ../applications/networking/calls { };
+
   perkeep = callPackage ../applications/misc/perkeep { };
 
   canto-curses = callPackage ../applications/networking/feedreaders/canto-curses { };
