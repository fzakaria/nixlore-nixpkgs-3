From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages/power: Fix build due to falsely declared dependency.
Date: Wed, 16 Mar 2016 20:16:20 +0000
Message-ID: <13959.c197527372@nixpkgs.nixlore.dev>
In-Reply-To: <13959@nixpkgs.nixlore.dev>
References: <13959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13959#issuecomment-197527372
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis error looks legit:
```
  File "/tmp/nix-build-python3.5-power-1.2.drv-0/power-1.2/power/win32.py", line 9, in <module>

    from ctypes import Structure, wintypes, POINTER, windll, WinError, pointer, WINFUNCTYPE

  File "/nix/store/ln2cn6g6rf116vaq1fgngaqzpzfq495x-python3-3.5.1/lib/python3.5/ctypes/wintypes.py", line 20, in <module>

    class VARIANT_BOOL(ctypes._SimpleCData):

ValueError: _type_ 'v' not supported

builder for ‘/nix/store/b97b169wh2xms79qk8vgh4agfv0xk57f-python3.5-power-1.2.drv’ failed with exit code 1

error: build of ‘/nix/store/b97b169wh2xms79qk8vgh4agfv0xk57f-python3.5-power-1.2.drv’ failed
```
