From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 1.0.3 -> 1.1
Date: Thu, 30 Aug 2018 19:24:50 +0000
Message-ID: <45800.c417437983@nixpkgs.nixlore.dev>
In-Reply-To: <45800@nixpkgs.nixlore.dev>
References: <45800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45800#issuecomment-417437983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45800&attempt_id=8c7297dc-595e-498d-8233-5fb4b9f3946d)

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
builder for '/nix/store/pcphr8a9wvs5xwd3iyaaigg4f7yvppxp-ninja-1.8.2.drv' failed with exit code 1
error: build of '/nix/store/pcphr8a9wvs5xwd3iyaaigg4f7yvppxp-ninja-1.8.2.drv' failed
```
