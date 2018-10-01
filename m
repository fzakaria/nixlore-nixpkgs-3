From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ckb-next: from 0.2.9 0 -> 0.3.1
Date: Mon, 01 Oct 2018 22:57:38 +0000
Message-ID: <47597.rc221782418@nixpkgs.nixlore.dev>
In-Reply-To: <47597.rc221731953@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev> <47597.rc221731953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597#discussion_r221782418
X-GitHub-Login: mvnetbiz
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

I don't know why that was put there before but it is fine without for me.
