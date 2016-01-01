From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update arduino package from 1.0.6 to 1.6.5-r3
Date: Fri, 01 Jan 2016 21:10:39 +0000
Message-ID: <10047.c168337347@nixpkgs.nixlore.dev>
In-Reply-To: <10047@nixpkgs.nixlore.dev>
References: <10047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10047#issuecomment-168337347
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4g I patched them manually. Added myself to `dialout` group.

```
patchelf --set-interpreter /nix/store/mibabdfiaznqaxqiy4bqhj3m9gaj45km-glibc-2.21/lib/ld-linux.so.2 --set-rpath /nix/store/jkycidwj1m3ai9pr3xj078924rq0avmz-gcc-4.9.3/lib/ launcher
patchelf --set-interpreter /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/ld-linux-x86-64.so.2 --set-rpath /nix/store/rfw2anwm0h7fz4gqjx3r9gr2dgkfdy0p-libusb-compat-0.1.5/lib  micronucleus
```

You also need to add some `udev` rules:
https://github.com/micronucleus/micronucleus/wiki/Ubuntu-Linux
