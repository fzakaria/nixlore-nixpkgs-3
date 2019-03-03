From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.wxPython: doesn't build on master
Date: Sun, 03 Mar 2019 02:15:42 +0000
Message-ID: <56569.c468980068@nixpkgs.nixlore.dev>
In-Reply-To: <56569@nixpkgs.nixlore.dev>
References: <56569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56569#issuecomment-468980068
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wxPython-3.0.2.0 is also falling during build of the Nvidia driver on unstable (`26d8a8c0eb2a88d55694249b099cdd2c89b2b06d`) . The culprit seems to be wxwidgets:

```
In file included from /nix/store/h6f31s0hlf8kp10ji4pgfxblh59cy97v-wxwidgets-3.0.4/include/wx/defs.h:27:0,
                 from /nix/store/h6f31s0hlf8kp10ji4pgfxblh59cy97v-wxwidgets-3.0.4/include/wx/wx.h:14,
                 from include/wx/wxPython/wxPython_int.h:35,
                 from src/helpers.cpp:17:
/nix/store/h6f31s0hlf8kp10ji4pgfxblh59cy97v-wxwidgets-3.0.4/include/wx/platform.h:183:10: fatal error: wx/setup.h: No such file or directory
 #include "wx/setup.h"
          ^~~~~~~~~~~~
compilation terminated.
error: command 'gcc' failed with exit status 1
```
