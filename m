From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] wxWidgets: move wxGTK-* to one wxWidgets folder
Date: Thu, 01 Sep 2016 10:26:52 +0000
Message-ID: <16192.c244039244@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192#issuecomment-244039244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `pythonPackages.wxPython`.

```
In file included from /nix/store/a9whppkflv4f6dq40hdw0lqxvs2srbl8-wxwidgets-3.1.0/include/wx/defs.h:20:0,
                 from /nix/store/a9whppkflv4f6dq40hdw0lqxvs2srbl8-wxwidgets-3.1.0/include/wx/wx.h:14,
                 from include/wx/wxPython/wxPython_int.h:35,
                 from src/helpers.cpp:17:
/nix/store/a9whppkflv4f6dq40hdw0lqxvs2srbl8-wxwidgets-3.1.0/include/wx/platform.h:136:22: fatal error: wx/setup.h: No such file or directory
compilation terminated.
error: command 'gcc' failed with exit status 1
builder for ‘/nix/store/53qfpc47b787wnfm2q0l4qgx44gnad1c-python2.7-wxPython-3.0.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/53qfpc47b787wnfm2q0l4qgx44gnad1c-python2.7-wxPython-3.0.2.0.drv’ failed
```
