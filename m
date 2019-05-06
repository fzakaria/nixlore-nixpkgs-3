From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 66.0.3 -> 66.0.4, firefox-esr: 60.6.1esr -> 60.6.2esr
Date: Mon, 06 May 2019 07:01:24 +0000
Message-ID: <61034.c489518498@nixpkgs.nixlore.dev>
In-Reply-To: <61034@nixpkgs.nixlore.dev>
References: <61034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61034#issuecomment-489518498
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0  Did it compile for you?

The `-esr` variant doesn't compile for me:

```
collect2: error: ld returned 1 exit status
make[3]: *** [/build/firefox-60.6.2/config/rules.mk:709: libxul.so] Error 1
make[3]: Leaving directory '/build/firefox-60.6.2/obj-x86_64-pc-linux-gnu/toolkit/library'
make[2]: *** [/build/firefox-60.6.2/config/recurse.mk:73: toolkit/library/target] Error 2
make[2]: Leaving directory '/build/firefox-60.6.2/obj-x86_64-pc-linux-gnu'
make[1]: *** [/build/firefox-60.6.2/config/recurse.mk:33: compile] Error 2
make[1]: Leaving directory '/build/firefox-60.6.2/obj-x86_64-pc-linux-gnu'
make: *** [/build/firefox-60.6.2/config/rules.mk:442: default] Error 2
```

https://gist.githubusercontent.com/andir/31a91c88f420e5ddd0afc68936d607b1/raw/857a55c3e78b836ec43a66b5c8a3a370b2d05507/build.log
