From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peervpn: init at 0.044
Date: Sat, 29 Oct 2016 14:10:15 +0000
Message-ID: <19971.rc85640707@nixpkgs.nixlore.dev>
In-Reply-To: <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
References: <19971@nixpkgs.nixlore.dev> <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19971#discussion_r85640707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/peervpn/default.nix b/pkgs/tools/networking/peervpn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    configurePhase = ''
> +      substituteInPlace Makefile \
> +        --replace "/usr/local/sbin" "$out/sbin"
> +    '';
> +
> +    installPhase = ''
> +      mkdir $out
> +      mkdir $out/sbin

the resulting package is empty. 

``` bash
$ find /nix/store/wfwrqh1mijjdgqsdy5rbkxmrq91kbbpv-peervpn-0-044
/nix/store/wfwrqh1mijjdgqsdy5rbkxmrq91kbbpv-peervpn-0-044
/nix/store/wfwrqh1mijjdgqsdy5rbkxmrq91kbbpv-peervpn-0-044/bin
/nix/store/wfwrqh1mijjdgqsdy5rbkxmrq91kbbpv-peervpn-0-044/sbin
```
