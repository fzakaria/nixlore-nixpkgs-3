From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Tue, 28 Apr 2020 04:20:13 +0000
Message-ID: <71286.c620371686@nixpkgs.nixlore.dev>
In-Reply-To: <71286@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#issuecomment-620371686
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work either:
```
[nix-shell:~/.cache/nix-review/pr-71286-1]$ python3Python 3.7.7 (default, Mar 10 2020, 06:34:06) 
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pylibftdi; pylibftdi.SerialDevice()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/95qjfhn4xbgpkr555qdcpmhrkba6mr0h-python3.8-pylibftdi-0.18.1/lib/python3.8/site-packages/pylibftdi/device.py", line 161, in __init__
    self.fdll = self.driver.fdll
  File "/nix/store/95qjfhn4xbgpkr555qdcpmhrkba6mr0h-python3.8-pylibftdi-0.18.1/lib/python3.8/site-packages/pylibftdi/driver.py", line 154, in fdll
    self._fdll = self._load_library('/nix/store/9h4143w27chfmidc42rz0m1rm9dslr35-libftdi1-1.4/lib/libftdi1.so')
  File "/nix/store/95qjfhn4xbgpkr555qdcpmhrkba6mr0h-python3.8-pylibftdi-0.18.1/lib/python3.8/site-packages/pylibftdi/driver.py", line 120, in _load_library
    name, search_list))
pylibftdi._base.LibraryMissingError: /nix/store/9h4143w27chfmidc42rz0m1rm9dslr35-libftdi1-1.4/lib/libftdi1.so library not found (search: ())
```
Maybe should be `cdll.LoadLibrary` instead.
