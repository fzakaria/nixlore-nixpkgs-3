From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ckb-next: from 0.2.9 0 -> 0.3.1
Date: Tue, 02 Oct 2018 16:23:37 +0000
Message-ID: <47597.rc222020542@nixpkgs.nixlore.dev>
In-Reply-To: <47597.rc221731953@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev> <47597.rc221731953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597#discussion_r222020542
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
> @@ -1,47 +1,54 @@
> [...]
> +    (substituteAll {
> +      name = "udev_rules.patch";
> +      src = ./udev_rules.patch;
> +      inherit gnused;
> +    })
>    ];
>  
>    doCheck = false;

That is because `false` is actually the default. What happens if you set it to `true` explicitly?
