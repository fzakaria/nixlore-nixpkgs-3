From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: reproducible build
Date: Wed, 15 Jul 2020 21:27:01 +0000
Message-ID: <87908.c659021585@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908#issuecomment-659021585
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw,
>
> ```
>     sed -i 's/$SOURCE_DATE_EPOCH/''${SOURCE_DATE_EPOCH}/' doc/Makefile.am
>     sed -i 's/$SOURCE_DATE_EPOCH/''${SOURCE_DATE_EPOCH}/' doc/Makefile.in
> ```
>
> ... appears to do the trick with the recently released 2.2.21, which includes the source date patch, but again, please correct me if I'm wrong. :)

I cannot confirm.
```
diff /nix/store/zk0rmj21ch7zgqxyjz7221dry3dcqv1v-gnupg-2.2.21/share/info/gnupg.info /nix/store/hbz49kavh7a8l6j0id90sn6220y10cii-gnupg-2.2.21/share/info/gnupg.info
3c3
< This is the 'The GNU Privacy Guard Manual' (version 2.2.21, April 2020).
---
> This is the 'The GNU Privacy Guard Manual' (version 2.2.21, July 2020).

```
`zk0...` is 2.2.21 with the `touch` method
`hbz...` applies you suggestion in `postPatch`
