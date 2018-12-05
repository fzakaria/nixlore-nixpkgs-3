From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.pyqt5: 5.10.1 -> 5.11.3
Date: Wed, 05 Dec 2018 15:56:27 +0000
Message-ID: <49400.c444536504@nixpkgs.nixlore.dev>
In-Reply-To: <49400@nixpkgs.nixlore.dev>
References: <49400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49400#issuecomment-444536504
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get `ModuleNotFoundError: No module named 'PyQt5.sip'` when using the pyrcc5 tool

It seems the sip module is now bundled in pyqt: http://pyqt.sourceforge.net/Docs/PyQt5/incompatibilities.html

This might be the solution: https://riverbankcomputing.com/pipermail/pyqt/2018-July/040494.html

Details:
 - http://pyqt.sourceforge.net/Docs/PyQt5/installation.html#downloading-sip
 - http://pyqt.sourceforge.net/Docs/sip4/installation.html#cmdoption-configure-py-sip-module

WIP patch (not working):
```
diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index f8cc7e8dc45..ee8a1ffbafc 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -14,6 +14,7 @@ buildPythonPackage rec {

   configurePhase = ''
     ${python.executable} ./configure.py \
+      --sip-module PyQt5.sip \
       -d $out/lib/${python.libPrefix}/site-packages \
       -b $out/bin -e $out/include
   '';
```

Maybe we should create a sip module dedicated for pyqt5 (with the `--sip-module`) and a standard sip module to be used outside (if it's useful)
