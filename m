From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Tue, 17 Jul 2018 17:31:03 +0000
Message-ID: <43473.c405663017@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-405663017
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few differences in the kernel configs but none explain the issue  (master vs 18.03):
```
λ diff /nix/store/8an4didr8fszwl38pv6yh1q6gw8mnw88-linux-config-4.14.56 /nix/store/30pnrb7whyvfrcp5x00bzd1czkiiz3y5-linux-config-4.14.56
3210c3210
< # CONFIG_RT2800USB_RT53XX is not set
---
> CONFIG_RT2800USB_RT53XX=y
8350c8350
< # CONFIG_KEY_DH_OPERATIONS is not set
---
> CONFIG_KEY_DH_OPERATIONS=y
8416c8416
< CONFIG_CRYPTO_KPP=m
---
> CONFIG_CRYPTO_KPP=y
8419c8419
< CONFIG_CRYPTO_DH=m
---
> CONFIG_CRYPTO_DH=y
8704c8704
< CONFIG_MPILIB=m
---
> CONFIG_MPILIB=y
```
