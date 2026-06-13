From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:59:21 +0000
Message-ID: <513364.rc3408666996@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408666996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613215921.puTpWi0AEVeh5fDfWBs-78ZrpVakqG7jfzn_pLNJbQo@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +      --replace-fail 'self.FIRMDIR = "/lib/firmware/hm2/"' \
> +      'self.FIRMDIR = os.environ.get("HM2_FIRMWARE_DIR", "${placeholder "out"}/firmware/hm2")'
> +
> +    substituteInPlace hal/drivers/mesa-hostmot2/hm2_eth.c \
> +      --replace-fail '/sbin/iptables' '/run/current-system/sw/bin/iptables'
> +
> +    substituteInPlace hal/drivers/mesa-hostmot2/hm2_eth.c \
> +      --replace-fail '/sbin/sysctl' '${sysctl}/bin/sysctl'

```suggestion
      --replace-fail '/sbin/iptables' '/run/current-system/sw/bin/iptables' \
      --replace-fail '/sbin/sysctl' '${sysctl}/bin/sysctl'
```
