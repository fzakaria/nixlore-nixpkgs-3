From: "bluecmd" <bluecmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Fri, 28 Jul 2023 19:25:06 +0000
Message-ID: <40835.c1656215935@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-1656215935
X-GitHub-Login: bluecmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kicad bindings in [bc3c3b4](https://github.com/NixOS/nixpkgs/commit/bc3c3b4a59c7fc65e52ce1f617b24a30c0b03c05), note I have not tested them.

I'm trying to use these but I am not able to do so. Seems PYTHONPATH is not updated to include the kicad module?
```
$ nix-shell -p python3Packages.kicad --run 'python3 -c "import sys, pprint; pprint.pprint(sys.path); import pcbnew"'
 '/nix/store/45dy86b5s375nqxksyc3w4lfawvdfs16-python3.11-cffi-1.15.1/lib/python3.11/site-packages',
 '/nix/store/fcb5xf03kxbfqrsh743ndzbcds940z1r-python3.11-pycparser-2.21/lib/python3.11/site-packages',
 '/nix/store/2pgjqb0m26i3k1lxlqnrmpf2a8if4yxi-python3-3.11.4/lib/python3.11/site-packages',
 '/nix/store/ksy60awn16la1mqbh89xijsc2fkc1y6c-python3.11-requests-2.29.0/lib/python3.11/site-packages',
 '/nix/store/66kwcfj9lpi1rfwwk028amknj4z2mdyd-python3.11-brotlicffi-1.0.9.2/lib/python3.11/site-packages',
 '/nix/store/jmjrxxpd4j8q5i8zx1gazmr7adw1rdhs-python3.11-certifi-2022.12.07/lib/python3.11/site-packages',
 '/nix/store/9bsjdiapg3asf97bih4v4qfyxfqvccx1-python3.11-charset-normalizer-3.0.1/lib/python3.11/site-packages',
 '/nix/store/a2497jzylmp8jy0jy2ddy5ymvn0gpgjp-python3.11-idna-3.4/lib/python3.11/site-packages',
 '/nix/store/ifpninh9rbpxvyixbqwv5gfx42c8d69a-python3.11-urllib3-1.26.14/lib/python3.11/site-packages',
 '/nix/store/h96ikah9achyvvh05v09nyfysji11zws-python3.11-brotli-1.0.9/lib/python3.11/site-packages',
 '/nix/store/mypm1ng0xi2nb79mj74fx807ml8qyvdb-python3.11-pysocks-1.7.1/lib/python3.11/site-packages',
 '/nix/store/04vqj99m9lpghg4jwg9lgv5gizkq91rz-python3.11-pyyaml-6.0/lib/python3.11/site-packages',
 '/nix/store/2pgjqb0m26i3k1lxlqnrmpf2a8if4yxi-python3-3.11.4/lib/python311.zip',
 '/nix/store/2pgjqb0m26i3k1lxlqnrmpf2a8if4yxi-python3-3.11.4/lib/python3.11',
 '/nix/store/2pgjqb0m26i3k1lxlqnrmpf2a8if4yxi-python3-3.11.4/lib/python3.11/lib-dynload']
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'pcbnew'
```
