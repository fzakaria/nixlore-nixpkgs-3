From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear (build tool): ignore wrapper
Date: Wed, 02 Nov 2016 18:17:43 +0000
Message-ID: <20070.c257953529@nixpkgs.nixlore.dev>
In-Reply-To: <20070@nixpkgs.nixlore.dev>
References: <20070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20070#issuecomment-257953529
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you, please, explain your setup? I tested it on an example from the issue and on the **bear** itself. For the former I get only `:

``` json
[
    {
        "command": "c++ -c -o CMakeFiles/bear_test.dir/test.cpp.o -B/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib/lib -B/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24/lib/ -idirafter /nix/store/s222vly64qrr3l4mqm6n3fsrkprhrnmm-glibc-2.24-dev/include -idirafter /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include-fixed -B/nix/store/wckiwf1m333akbm3d7pyrj57g3i39367-gcc-wrapper-5.4.0/bin/ -O2 -D_FORTIFY_SOURCE=2 -fstack-protector-strong --param ssp-buffer-size=4 -fPIC -fno-strict-overflow -Wformat -Wformat-security -Werror=format-security /run/user/1111/tmp.i2CRzRzekp/test.cpp", 
        "directory": "/run/user/1111/tmp.i2CRzRzekp", 
        "file": "/run/user/1111/tmp.i2CRzRzekp/test.cpp"
    }
]
```
