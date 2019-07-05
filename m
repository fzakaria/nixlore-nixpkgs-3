From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cozy-0.6.7 fails to run
Date: Fri, 05 Jul 2019 18:40:37 +0000
Message-ID: <57029.c508836699@nixpkgs.nixlore.dev>
In-Reply-To: <57029@nixpkgs.nixlore.dev>
References: <57029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57029#issuecomment-508836699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in 19.03 as well.
```
$ cozy                                                                                                ✔  5123  20:39:54 
Traceback (most recent call last):
  File "/nix/store/bhyhk39yxiszg8rx0rsmkrl633jywips-cozy-0.6.7/bin/..com.github.geigi.cozy-wrapped-wrapped", line 36, in <module>
    from cozy.ui import CozyUI
  File "/nix/store/bhyhk39yxiszg8rx0rsmkrl633jywips-cozy-0.6.7/lib/python3.7/site-packages/cozy/ui.py", line 5, in <module>
    gi.require_version('Gst', '1.0')
  File "/nix/store/qilk9npmnbgnp0ypf7s0bjh20qh3ylqh-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available
```
```
$ nix-info                                                                                            ✔  5122  20:39:51 
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.2.2, channels(root): "nixos-19.03.173052.aef662d2eb5, nixos-hardware, nixos-unstable-19.09pre182971.a1dd419c1ff", channels(hexa): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
````
