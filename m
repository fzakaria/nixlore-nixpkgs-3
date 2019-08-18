From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 22:20:43 +0000
Message-ID: <66762.c522361212@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522361212
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more yakshaving, by adding knobs to strip the `python-config` things, `IDLE`, `tkinter`, tests, and all the compiled bytecode (which we can remove, but not the `.py` files).
All these changes didn't trigger a rebuild of the existing `python3` package.

The `python3Minimal` derivation got down to 23MiB:

```
30M     /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27
280K    /nix/store/1nrimml11nlg7spkrq0ki1337cjc4222-expat-2.2.7
64K     /nix/store/8pivgdaciz2add2wv7ff13gbz0rijs3f-libffi-3.2.1
88K     /nix/store/g8al6vdf21mgfi5774qx6r6cil1j7zr8-bzip2-1.0.6.0.1
408K    /nix/store/ji9kpgmbddkv2l2szzjfqinhja2322k0-xz-5.2.4
152K    /nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11
1.4M    /nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23
23M     /nix/store/bcjr7rn1zqmji5igff3zsk8b0zxwh6vp-python3-minimal-3.7.4
1.1M    /nix/store/1jk0fd4jdg8k20dwwrqbrm7zckbrbzck-python3.7-setuptools-41.0.1
8.7M    /nix/store/cnfvks0ydnkxf5vmrq9ay1wd0mvp0ix8-python3.7-pip-19.1.1
964K    /nix/store/f7050r2xdwxq44asbcdip2s8pk8lb2ip-python3-minimal-3.7.4-env
65M     total
```
