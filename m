From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lutris/proton depends on security lib
Date: Sun, 10 May 2020 08:14:17 +0000
Message-ID: <84420.c626290695@nixpkgs.nixlore.dev>
In-Reply-To: <84420@nixpkgs.nixlore.dev>
References: <84420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84420#issuecomment-626290695
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @DamienCassou

Yes, this is still needed in 20.03 and current unstable. To reproduce install Proton 5 via Steam and select it as a Wine runner in Lutris. Any program configured to use the Proton 5 runner will fail very early with:
```
Traceback (most recent call last):
  File "/nix/store/bn1jcmmf4xphh7q60mddhyacm3wlxq7k-lutris-original-0.5.5/share/lutris/bin/lutris-wrapper", line 16, in <module>
    from lutris.util.log import logger
  File "/nix/store/bn1jcmmf4xphh7q60mddhyacm3wlxq7k-lutris-original-0.5.5/lib/python3.7/site-packages/lutris/util/log.py", line 6, in <module>
    from gi.repository import GLib
  File "/nix/store/p977hjqi6afczl5wx7nn0k7lacys3vvv-python3.7-pygobject-3.36.0/lib/python3.7/site-packages/gi/__init__.py", line 42, in <module>
    from . import _gi
ImportError: libselinux.so.1: cannot open shared object file: No such file or directory
```
