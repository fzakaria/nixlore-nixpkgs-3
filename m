From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Tue, 28 Nov 2017 05:16:37 +0000
Message-ID: <32095.rc153397382@nixpkgs.nixlore.dev>
In-Reply-To: <32095.rc153146693@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev> <32095.rc153146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#discussion_r153397382
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentx/default.nix b/pkgs/applications/misc/opentx/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [
> +    cmake gcc-arm-embedded
> +    python python.pkgs.pyqt4
> +    qt5.full SDL gmock

It's needed:
```
-- Build files have been written to: /tmp/nix-build-opentx-2.2.0.drv-2/opentx-2.2.0-src/build
building
build flags: -j8 -l8 SHELL=/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash
Scanning dependencies of target taranis_xbm
[  0%] Generating sticks.lbm
Traceback (most recent call last):
  File "/tmp/nix-build-opentx-2.2.0.drv-2/opentx-2.2.0-src/radio/util/img2lbm.py", line 9, in <module>
    from PyQt4 import Qt, QtGui
ImportError: No module named PyQt4
make[2]: *** [radio/src/bitmaps/212x64/CMakeFiles/taranis_xbm.dir/build.make:61: radio/src/bitmaps/212x64/sticks.lbm] Error 1
make[1]: *** [CMakeFiles/Makefile2:520: radio/src/bitmaps/212x64/CMakeFiles/taranis_xbm.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for ‘/nix/store/fafad88azc5mh0xdd9by1sflglws6hdn-opentx-2.2.0.drv’ failed with exit code 2
error: build of ‘/nix/store/fafad88azc5mh0xdd9by1sflglws6hdn-opentx-2.2.0.drv’ failed
```
I still need help with the missing Qt5 files error.
