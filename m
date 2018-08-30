From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 1.0.3 -> 1.1
Date: Thu, 30 Aug 2018 19:24:29 +0000
Message-ID: <45800.c417437886@nixpkgs.nixlore.dev>
In-Reply-To: <45800@nixpkgs.nixlore.dev>
References: <45800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45800#issuecomment-417437886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45800&attempt_id=783dc994-161b-4bca-8ac1-e1c544767531)

Attempted: ninja

Partial log (click to expand)
```
  what():  basic_string::erase: __pos (which is 4) > this->size() (which is 3)
bootstrapping ninja...
Traceback (most recent call last):
  File "configure.py", line 466, in <module>
    if has_re2c():
  File "configure.py", line 463, in has_re2c
    return int(proc.communicate()[0], 10) >= 1103
ValueError: invalid literal for int() with base 10: ''
builder for '/nix/store/kp71n6a7aij4sf9dpibss8h3aiynmdi4-ninja-1.8.2.drv' failed with exit code 1
error: build of '/nix/store/kp71n6a7aij4sf9dpibss8h3aiynmdi4-ninja-1.8.2.drv' failed
```
