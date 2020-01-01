From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m64py: init at 0.2.4
Date: Wed, 01 Jan 2020 11:31:44 +0000
Message-ID: <76778.patch.778fffa6de96@nixpkgs.nixlore.dev>
In-Reply-To: <76778@nixpkgs.nixlore.dev>
References: <76778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76778/commits/778fffa6de962e9b442a884c01352baca84d1907
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/m64py/default.nix | 51 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/misc/emulators/m64py/default.nix

diff --git a/pkgs/misc/emulators/m64py/default.nix b/pkgs/misc/emulators/m64py/default.nix
new file mode 100644
index 000000000000..d9d464058c24
--- /dev/null
+++ b/pkgs/misc/emulators/m64py/default.nix
@@ -0,0 +1,51 @@
+{ lib, fetchFromGitHub, mupen64plus, python3Packages, wrapQtAppsHook }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "m64py";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "mupen64plus";
+    repo = "mupen64plus-ui-python";
+    # As of 2020-01-01, the latest release of m64py is 0.2.4.  However,
+    # this was released in 2017, and there hasn't been a new release since
+    # then.  There have been a few commits to the repo since 0.2.4
+    # improving things, so we use the latest commit from the repo as of
+    # 2020-01-01.
+    rev = "30e05dd9a357bf6e56fc2b23cf64f5d0ada03192";
+    sha256 = "1x5shgg4jrafyb0axk39m3n6p28n0ylniv5hchrh9qbqq6zb1v5r";
+  };
+
+  propagatedBuildInputs =
+    (with python3Packages; [
+      pyqt5
+      pysdl2
+    ]) ++
+    [ mupen64plus
+    ];
+
+  nativeBuildInputs =
+    (with python3Packages; [
+      pyqt5
+    ]) ++
+    [ wrapQtAppsHook
+    ];
+
+  dontWrapQtApps = true;
+
+  postFixup = ''
+    wrapPythonPrograms
+
+    wrapQtApp "$out/bin/m64py" \
+      --prefix PATH : "${mupen64plus}/bin" \
+      --prefix LD_LIBRARY_PATH : "${mupen64plus}/lib" \
+      --run 'cd "${mupen64plus}/lib"'
+  '';
+
+  meta = with lib; {
+    description = "A Qt5 front-end (GUI) for Mupen64Plus";
+    maintainers = with maintainers; [ cdepillabout ];
+    license = licenses.gpl3;
+    homepage = "https://github.com/mupen64plus/mupen64plus-ui-python";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f23dbd8ab28..5d772d643e51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24741,6 +24741,8 @@ in
 
   mupen64plus = callPackage ../misc/emulators/mupen64plus { };
 
+  m64py = libsForQt5.callPackage ../misc/emulators/m64py { };
+
   muse = callPackage ../applications/audio/muse { };
 
   musly = callPackage ../applications/audio/musly { };
