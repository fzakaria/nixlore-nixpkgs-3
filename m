From: "J. David Stark" <david@jdavidstark.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dangerzone: init at 0.11.2
Date: Wed, 30 Dec 2026 15:32:02 +0000
Message-ID: <609475.patch.0a9e1293f4c8@nixpkgs.nixlore.dev>
In-Reply-To: <609475@nixpkgs.nixlore.dev>
References: <609475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609475/commits/0a9e1293f4c8fead7ca73a2a0fd54b8f3a900660
X-GitHub-Login: dstark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  74 +++++++++-----
 pkgs/by-name/da/dangerzone/package.nix | 130 +++++++++++++++++++++++++
 2 files changed, 182 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/da/dangerzone/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75a49c3e9fdc..4b5347c7e446 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1156,6 +1156,13 @@
     githubId = 58955;
     name = "Dmitry Vyal";
   };
+  akari202 = {
+    name = "Akari";
+    github = "Akari202";
+    githubId = 84194114;
+    email = "akari202@akada.dev";
+    keys = [ { fingerprint = "7682 D251 F2D7 499E 0F33  18C9 5CC5 B65B 33C5 5E24"; } ];
+  };
   akavel = {
     email = "czapkofan@gmail.com";
     github = "akavel";
@@ -2754,6 +2761,12 @@
     githubId = 91414737;
     keys = [ { fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F"; } ];
   };
+  AshamedConsequence = {
+    name = "Maxime Morize";
+    email = "maxime.morize@outlook.com";
+    github = "AshamedConsequence";
+    githubId = 60143430;
+  };
   ashgillman = {
     email = "gillmanash@gmail.com";
     github = "ashgillman";
@@ -8090,6 +8103,12 @@
     github = "dsluijk";
     githubId = 8537327;
   };
+  dstark = {
+    name = "J. David Stark";
+    email = "david@jdavidstark.com";
+    github = "dstark";
+    githubId = 205528;
+  };
   dstathis = {
     email = "dylan.stephano-shachter@canonical.com";
     github = "dstathis";
@@ -10296,6 +10315,11 @@
     github = "ftsimas";
     githubId = 47324723;
   };
+  fuchsrot = {
+    name = "Sebastian Kempken";
+    github = "fuchsrot";
+    githubId = 11563090;
+  };
   fufexan = {
     email = "fufexan@protonmail.com";
     github = "fufexan";
@@ -11848,6 +11872,7 @@
   };
   herbetom = {
     email = "nixos@tomherbers.de";
+    matrix = "@tom:dragar.de";
     github = "herbetom";
     githubId = 15121114;
     name = "Tom Herbers";
@@ -12916,6 +12941,13 @@
     githubId = 13622947;
     keys = [ { fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293"; } ];
   };
+  isomarcte = {
+    name = "David Strawn";
+    email = "isomarcte@isomarcte.io";
+    github = "isomarcte";
+    githubId = 6734045;
+    keys = [ { fingerprint = "1B71 490A D2B1 3426 19DF  5B6F 8AC6 325F 222B C9D8"; } ];
+  };
   isotoxal = {
     name = "Abhinav Kuruvila Joseph";
     email = "abhinavkuruvila@proton.me";
@@ -14447,14 +14479,6 @@
     github = "Jojo4GH";
     githubId = 36777568;
   };
-  jojosch = {
-    name = "Johannes Schleifenbaum";
-    email = "johannes@js-webcoding.de";
-    matrix = "@jojosch:jswc.de";
-    github = "jojosch";
-    githubId = 327488;
-    keys = [ { fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0"; } ];
-  };
   jokatzke = {
     email = "jokatzke@fastmail.com";
     github = "jokatzke";
@@ -17408,6 +17432,12 @@
     githubId = 61109829;
     name = "Litchi Pi";
   };
+  liu-bits = {
+    email = "liu20150413@gmail.com";
+    github = "Liu-bits";
+    githubId = 305512939;
+    name = "Liu-bits";
+  };
   livnev = {
     email = "lev@liv.nev.org.uk";
     github = "livnev";
@@ -19046,6 +19076,12 @@
     githubId = 2075353;
     name = "Matt Polzin";
   };
+  mattrobenolt = {
+    email = "m@robenolt.com";
+    github = "mattrobenolt";
+    githubId = 375744;
+    name = "Matt Robenolt";
+  };
   MattSturgeon = {
     email = "matt@sturgeon.me.uk";
     github = "MattSturgeon";
@@ -19952,12 +19988,6 @@
     githubId = 55756477;
     name = "Míma Hlaváček";
   };
-  mimame = {
-    email = "miguel.madrid.mencia@gmail.com";
-    github = "mimame";
-    githubId = 3269878;
-    name = "Miguel Madrid Mencía";
-  };
   mimvoid = {
     github = "mimvoid";
     githubId = 153698678;
@@ -24141,9 +24171,9 @@
     github = "plamper";
     githubId = 59016721;
   };
-  Plarpoon = {
+  plarpoon = {
     name = "Alessandro Suha";
-    github = "Plarpoon";
+    github = "plarpoon";
     githubId = 40299833;
   };
   PlasmaPower = {
@@ -28129,12 +28159,6 @@
     githubId = 254799;
     name = "Simon Kämpe";
   };
-  simonvandel = {
-    email = "simon.vandel@gmail.com";
-    github = "simonvandel";
-    githubId = 2770647;
-    name = "Simon Vandel Sillesen";
-  };
   sinanmohd = {
     name = "Sinan Mohd";
     email = "sinan@sinanmohd.com";
@@ -33154,6 +33178,12 @@
     githubId = 17534323;
     name = "Quentin Vaucher";
   };
+  xitonight = {
+    email = "xitonight@gmail.com";
+    github = "Xitonight";
+    githubId = 94203067;
+    name = "Xitonight";
+  };
   xlambein = {
     email = "xlambein@gmail.com";
     github = "xlambein";
diff --git a/pkgs/by-name/da/dangerzone/package.nix b/pkgs/by-name/da/dangerzone/package.nix
new file mode 100644
index 000000000000..34c22082fffb
--- /dev/null
+++ b/pkgs/by-name/da/dangerzone/package.nix
@@ -0,0 +1,130 @@
+# Prepared with Lumo (https://lumo.proton.me/)
+# Requires `virtualisation.podman.enable = true;`
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  icoutils,
+  cosign,
+  podman,
+  tesseract,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "dangerzone";
+  version = "0.11.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "freedomofpress";
+    repo = "dangerzone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iRNl5HCHGGLQNxTU09yda4jN5Z+ZUPNG1POISKYeRv8=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  nativeBuildInputs = [
+    icoutils
+  ];
+
+  # [tool.poetry.dependencies] in pyproject.toml
+  dependencies = with python3Packages; [
+    click
+    colorama
+    packaging
+    platformdirs
+    pymupdf
+    pyside6
+    pyxdg
+    requests
+    shiboken6
+  ];
+
+  # Dangerzone shells out to `podman` and expects a working rootless Podman.
+  # Making the binary resolvable here is all a package can do; NixOS users
+  # still need `virtualisation.podman.enable = true;` (and
+  # `virtualisation.containers.enable = true;`), which a package cannot set.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ podman ])
+  ];
+
+  # The test suite needs Podman, a container image and a Qt display, none of
+  # which are available in the build sandbox. Uncomment if the default check
+  # phase fails in OfBorg:
+  # doCheck = false;
+
+  postPatch = ''
+    # Upstream's metadata declares "PySide6-Essentials", which nixpkgs does
+    # not ship (there is no Essentials/Addons split). Strip it so
+    # pythonRuntimeDepsCheckHook passes; pyside6 provides the modules.
+    sed -i '/^PySide6-Essentials[[:space:]]*=/d' pyproject.toml
+
+    # Two Linux assumptions that break under Nix:
+    #   1. get_resource_path() uses Path(sys.prefix) / "share" / "dangerzone"
+    #   2. get_tessdata_dir() only probes /usr/share/tessdata, etc.
+    substituteInPlace dangerzone/util.py \
+      --replace-fail 'prefix = Path(sys.prefix) / "share" / "dangerzone"' \
+                     "prefix = Path(\"$out/share/dangerzone\")" \
+      --replace-fail 'tessdata_dirs = [' \
+                     "tessdata_dirs = [ Path(\"${tesseract}/share/tessdata\"),"
+  '';
+
+  # Upstream's `poetry run mazette install` populates share/vendor with cosign
+  # (and podman/gvproxy on macOS only) and share/tessdata. On Linux tessdata
+  # comes from tesseract and podman from the wrapper above, but cosign is
+  # required to download and verify the sandbox image signatures
+  # (dangerzone/updater/cosign.py), so install it into share/vendor/cosign.
+  # Upstream pins cosign 3.1.6; nixpkgs currently ships 3.1.7.
+  postInstall = ''
+    mkdir -p $out/share/dangerzone/vendor
+
+    # Verify this directory exists in the source tarball. If share/ is only
+    # created by `mazette install` (not run here), build the icon instead.
+    if [ -d share ]; then
+      cp -r share/. $out/share/dangerzone/
+    fi
+
+    ln -s ${lib.getExe cosign} $out/share/dangerzone/vendor/cosign
+
+    # Desktop entry, same file the .deb ships (install/linux/).
+    # The entry's Exec=dangerzone %F resolves via $out/bin on PATH.
+    install -Dm644 install/linux/press.freedom.dangerzone.desktop \
+      $out/share/applications/press.freedom.dangerzone.desktop
+
+    # Icons: share/dangerzone.ico bundles every raster size upstream has.
+    # Extract each size with icotool (filenames NAME_<W>x<H>x<bpp>.png)
+    # and install into the matching hicolor directory, so GNOME never has
+    # to scale an icon up.
+    if [ -f $out/share/dangerzone/dangerzone.ico ]; then
+      rm -rf icon-extract && mkdir icon-extract
+      icotool -x -o icon-extract $out/share/dangerzone/dangerzone.ico
+      for f in icon-extract/*.png; do
+        dim=$(basename "$f" | sed -E 's/.*_([0-9]+x[0-9]+)x[0-9]+\.png/\1/')
+        install -Dm644 "$f" \
+          "$out/share/icons/hicolor/$dim/apps/press.freedom.dangerzone.png"
+      done
+
+      # Legacy fallback for non-hicolor consumers: the largest extracted size.
+      largest=$(ls -S icon-extract/*.png | head -n1)
+      install -Dm644 "$largest" \
+        $out/share/pixmaps/press.freedom.dangerzone.png
+    fi
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Take potentially dangerous PDFs, office documents, or images and convert them to safe PDFs";
+    homepage = "https://dangerzone.rocks";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ dstark ];
+    mainProgram = "dangerzone";
+    platforms = lib.platforms.linux;
+  };
+})
