From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python.pkgs.mycroft-precise: init at 2020-02-14
Date: Mon, 11 May 2020 20:19:44 +0000
Message-ID: <87621.patch.4fafd923ab86@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/4fafd923ab86d15abe62abd59b10bdb39516d946
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mycroft-precise/default.nix               | 84 +++++++++++++++++++
 .../python-modules/precise-runner/default.nix | 26 ++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/python-modules/mycroft-precise/default.nix
 create mode 100644 pkgs/development/python-modules/precise-runner/default.nix

diff --git a/pkgs/development/python-modules/mycroft-precise/default.nix b/pkgs/development/python-modules/mycroft-precise/default.nix
new file mode 100644
index 000000000000..25e8a3650d58
--- /dev/null
+++ b/pkgs/development/python-modules/mycroft-precise/default.nix
@@ -0,0 +1,84 @@
+{ buildPythonPackage
+, stdenv
+, autoreconfHook
+, fetchFromGitHub
+, fetchpatch
+, pkgconfig
+, alsaLib
+, libtool
+, icu
+, libpulseaudio
+
+, scipy
+# , bbopt
+, tensorflow_2
+, prettyparse
+, Keras
+, wavio
+, pyache
+, precise-runner
+, pyaudio
+, sonopy
+, speechpy
+, fitipy
+, attrs
+, numpy
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "mycroft-precise";
+  version = "2020-02-14"; # TODO 0.3.0
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = "mycroft-precise";
+    rev = "db4e3f52b49e0b74b9ee6a4c969c3c45cc98dc7f";
+    sha256 = "1gfc949ms889aw3ingfhnmkxapyb6h5488c23hh543jkkg7rh0m3";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "tf-2.x";
+      url = "https://github.com/MycroftAI/mycroft-precise/pull/141.patch";
+      sha256 = "07irlfipnia2fcyxg7cwlx42xvjbyq4h9fv1sbxpdl2mb1642f1w";
+    })
+  ];
+
+  postPatch = ''
+    sed -i "s/'tensorflow-gpu[^']*'/'tensorflow'/" setup.py
+    sed -i 's/typing/typing; python_version<"3.5"/' setup.py # not for newer python
+  '';
+
+  # https://github.com/MycroftAI/mycroft-precise/pull/141
+  propagatedBuildInputs = [
+    tensorflow_2
+    prettyparse
+    Keras
+    wavio
+    pyache
+    precise-runner
+    pyaudio
+    sonopy
+    speechpy
+    fitipy
+    attrs
+    numpy
+
+    alsaLib
+    libpulseaudio
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A lightweight, simple-to-use, RNN wake word listener";
+    homepage = "https://github.com/MycroftAI/mycroft-precise";
+    license = licenses.asl20;
+    changelog = "https://github.com/MycroftAI/mycroft-precise/releases/tag/v${version}";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ timokau ];
+  };
+}
diff --git a/pkgs/development/python-modules/precise-runner/default.nix b/pkgs/development/python-modules/precise-runner/default.nix
new file mode 100644
index 000000000000..63fcc9a85d12
--- /dev/null
+++ b/pkgs/development/python-modules/precise-runner/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, mycroft-precise
+, pyaudio
+}:
+
+buildPythonPackage rec {
+  pname = "precise-runner";
+  inherit (mycroft-precise) version src;
+
+  sourceRoot = "source/runner";
+
+  propagatedBuildInputs = [
+    pyaudio
+  ];
+
+  meta = with lib; {
+    description = "Wrapper to use Mycroft Precise Wake Word Listener";
+    homepage = "https://github.com/MycroftAI/mycroft-precise/blob/dev/runner";
+    license = licenses.asl20;
+    changelog = "https://github.com/MycroftAI/mycroft-precise/releases/tag/v${version}";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ timokau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5f357e03f01..c11aa32e15d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2391,6 +2391,8 @@ in {
 
   mxnet = callPackage ../development/python-modules/mxnet { };
 
+  mycroft-precise = callPackage ../development/python-modules/mycroft-precise { };
+
   parsy = callPackage ../development/python-modules/parsy { };
 
   portalocker = callPackage ../development/python-modules/portalocker { };
@@ -3235,6 +3237,8 @@ in {
 
   poyo = callPackage ../development/python-modules/poyo { };
 
+  precise-runner = callPackage ../development/python-modules/precise-runner { };
+
   priority = callPackage ../development/python-modules/priority { };
 
   prov = callPackage ../development/python-modules/prov { };
