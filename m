From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zim: 0.68 -> 0.69
Date: Sat, 22 Dec 2018 12:09:47 +0000
Message-ID: <52658.c449565790@nixpkgs.nixlore.dev>
In-Reply-To: <52658@nixpkgs.nixlore.dev>
References: <52658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52658#issuecomment-449565790
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on here, those symbols are in libgmodule so it must not be linking against it correctly somehow.

```
$ nm -g /nix/store/rr6hp7ys7ivp5y29mmxvprc6prfrnild-glib-2.58.1/lib/libgmodule-2.0.0.dylib
0000000000002ab0 T _g_module_build_path
00000000000028a0 T _g_module_close
00000000000026f0 T _g_module_error
0000000000002a40 T _g_module_make_resident
0000000000002a70 T _g_module_name
0000000000001df0 T _g_module_open
0000000000001dc0 T _g_module_supported
0000000000002710 T _g_module_symbol
```
