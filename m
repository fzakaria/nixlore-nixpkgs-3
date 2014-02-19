From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add node-webkit, app runtime based on Chromium and node.js
Date: Wed, 19 Feb 2014 23:26:34 +0000
Message-ID: <1507.c35563670@nixpkgs.nixlore.dev>
In-Reply-To: <1507@nixpkgs.nixlore.dev>
References: <1507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1507#issuecomment-35563670
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but you have a wrapper that defines LD_LIBRARY_PATH pointing to all
required libs located in $out/bin/nw
On Feb 20, 2014 12:21 AM, "Domen Kožar" notifications@github.com wrote:

> $ ldd /nix/store/3k1cdv12wlbra1jqqj5zk7v5lh1l58h4-node-webkit-0.8.4/share/node-webkit/nw
>         linux-vdso.so.1 (0x00007fff037fe000)
>         libX11.so.6 => not found
>         libXrender.so.1 => not found
>         librt.so.1 => /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/lib/librt.so.1 (0x00007f559e3c3000)
>         libdl.so.2 => /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/lib/libdl.so.2 (0x00007f559e1bf000)
>         libgobject-2.0.so.0 => not found
>         libglib-2.0.so.0 => not found
>         libgtk-x11-2.0.so.0 => not found
>         libgdk-x11-2.0.so.0 => not found
>         libatk-1.0.so.0 => not found
>         libpangocairo-1.0.so.0 => not found
>         libgdk_pixbuf-2.0.so.0 => not found
>         libcairo.so.2 => not found
>         libpango-1.0.so.0 => not found
>         libfreetype.so.6 => not found
>         libfontconfig.so.1 => not found
>         libXcomposite.so.1 => not found
>         libasound.so.2 => not found
>         libXdamage.so.1 => not found
>         libXext.so.6 => not found
>         libXfixes.so.3 => not found
>         libnss3.so => not found
>         libnssutil3.so => not found
>         libsmime3.so => not found
>         libplc4.so => not found
>         libnspr4.so => not found
>         libgconf-2.so.4 => not found
>         libpthread.so.0 => /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/lib/libpthread.so.0 (0x00007f559dfa1000)
>         libexpat.so.1 => not found
>         libdbus-1.so.3 => not found
>         libudev.so.0 => not found
>         libstdc++.so.6 => not found
>         libm.so.6 => /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/lib/libm.so.6 (0x00007f559dc9e000)
>         libgcc_s.so.1 => not found
>         libc.so.6 => /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/lib/libc.so.6 (0x00007f559d8ef000)
>         /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/lib/ld-linux-x86-64.so.2 (0x00007f559e5cb000)
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1507#issuecomment-35562931
> .
