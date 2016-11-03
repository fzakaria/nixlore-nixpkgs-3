From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Chromium updates with GN build
Date: Thu, 03 Nov 2016 10:43:36 +0000
Message-ID: <20120.c258110515@nixpkgs.nixlore.dev>
In-Reply-To: <20120@nixpkgs.nixlore.dev>
References: <20120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20120#issuecomment-258110515
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failing because `pkg-config` is missing `gtk-3.0`:

```
configuring
ERROR at //build/config/linux/pkg_config.gni:85:17: Script returned non-zero exit code.
    pkgresult = exec_script(pkg_config_script, args, "value")
                ^----------
Current dir: /tmp/nix-build-chromium-56.0.2906.0.drv-0/chromium-56.0.2906.0/out/Release/
Command: python -- /tmp/nix-build-chromium-56.0.2906.0.drv-0/chromium-56.0.2906.0/build/config/linux/pkg-config.py gmodule-2.0 gtk+-3.0 gthread-2.0
Returned 1.
stderr:

Package gtk+-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gtk+-3.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gtk+-3.0' found
Could not run pkg-config.

See //build/config/linux/gtk3/BUILD.gn:14:1: whence it was called.
pkg_config("gtk3_internal_config") {
^-----------------------------------
See //chrome/browser/ui/libgtkui/BUILD.gn:143:12: which caused the file to be included.
           "//build/config/linux/gtk3",
           ^--------------------------

builder for ‘/nix/store/a10v51vzpw9wxi3pdhh781xjx7jwixdy-chromium-56.0.2906.0.drv’ failed with exit code 1
```
