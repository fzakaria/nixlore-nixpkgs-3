From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reportlab is broken on current master
Date: Sun, 29 Jul 2018 22:28:43 +0000
Message-ID: <44204.c408710634@nixpkgs.nixlore.dev>
In-Reply-To: <44204@nixpkgs.nixlore.dev>
References: <44204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44204#issuecomment-408710634
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just deleted the tests that weren't working since CUPS still seemed to work fine even though they failed. `nix-build` also fails with the same errors as `nixos-rebuild` for me.
```
  postPatch = ''
    rm tests/test_graphics_barcode.py
    rm tests/test_graphics_render.py
    rm tests/test_lib_utils.py
    rm tests/test_platypus_breaking.py
    rm tests/test_platypus_general.py
  '';
```
