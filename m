From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Wed, 27 Oct 2021 07:47:45 +0000
Message-ID: <82609.c952630988@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-952630988
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following in my config:

default.nix
```nix

{ lib
, stdenv
, fetchFromGitHub
, buildPythonPackage
, meson
, sassc
, which
, ninja
, wrapQtAppsHook
, intltool
, requests
, pyqt5
, pyqtwebengine
, colorama
, colour
, setproctitle
, imagemagick
, openrazer
}:

buildPythonPackage rec {
  pname = "polychromatic";
  version = "0.7.2";

  format = "other";

  src = fetchFromGitHub {
    owner = "polychromatic";
    repo = "polychromatic";
    rev = "v${version}";
    sha256 = "109p89d56qp0pybhrwx9n7xzj5jg74pihh4ic5c6nzjbyjkc9xjn";
  };

  patches = [
    ./data_dir.patch
  ];

  nativeBuildInputs = [
    wrapQtAppsHook
    meson
    ninja
    sassc
    which
  ];

  preConfigure = "patchShebangs .";

  propagatedBuildInputs = [
    colour
    colorama
    setproctitle
    requests
    pyqt5
    pyqtwebengine
    openrazer
  ];

  buildInputs = [
    intltool
    imagemagick
  ];
  makeWrapperArgs = [
    "\${qtWrapperArgs[@]}"
  ];
}

```
overlay (`callPackage`)
```nix
{
  polychromatic = super.python3Packages.callPackage ./polychromatic {
    inherit (super) meson sassc which;
    inherit (super.libsForQt5) wrapQtAppsHook;
  };
}
```
data_dir.patch
```diff

diff --git a/pylib/common.py b/pylib/common.py
index 7bbda38..8fb8963 100755
--- a/pylib/common.py
+++ b/pylib/common.py
@@ -108,8 +108,8 @@ class Paths(object):
         """
         module_path = __file__
 
-        if os.path.exists(os.path.join(os.path.dirname(module_path), "../data/img/")):
-            return os.path.abspath(os.path.join(os.path.dirname(module_path), "../data/"))
+        if os.path.exists(os.path.join(os.path.dirname(module_path), "../../../../share/polychromatic/img/")):
+            return os.path.abspath(os.path.join(os.path.dirname(module_path), "../../../../share/polychromatic"))
 
         for directory in ["/usr/local/share/polychromatic", "/usr/share/polychromatic"]:
             if os.path.exists(directory):


```
I do not care about the tray so it probably does not work. I hope this helps
