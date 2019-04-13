From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: Add dbus to CMakeLists (fix)
Date: Sat, 13 Apr 2019 16:22:59 +0000
Message-ID: <59404.c482831538@nixpkgs.nixlore.dev>
In-Reply-To: <59404@nixpkgs.nixlore.dev>
References: <59404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59404#issuecomment-482831538
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a new problem now:
```
                 from /build/source/config.cpp:24:
/nix/store/3zkpjgjyfxnxz8kdkf07f099kpfbdjlz-kconfigwidgets-5.56.0-dev/include/KF5/KConfigWidgets/kcmodule.h:29:10: fatal error: kauthaction.h: No such file or directory
 #include <kauthaction.h>
          ^~~~~~~~~~~~~~~
compilation terminated.
```
According to hydra it broke here
https://hydra.nixos.org/build/89244876, when kauth was updated from 5.53 to 5.54.
