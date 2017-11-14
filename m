From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp: makes linux_mptcp.override works
Date: Tue, 14 Nov 2017 01:48:54 +0000
Message-ID: <31596.rc150717853@nixpkgs.nixlore.dev>
In-Reply-To: <31596.rc150497036@nixpkgs.nixlore.dev>
References: <31596@nixpkgs.nixlore.dev> <31596.rc150497036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31596#discussion_r150717853
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp.nix b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
> @@ -43,4 +43,4 @@ import ./generic.nix (args // rec {
>      TCP_CONG_BALIA m
>  
>    '' + (args.extraConfig or "");
> -} // (args.argsOverride or {}))
> +} // args // (args.argsOverride or {}))

I saw the args.argsOverride afterwards. Any technical reason for args.argsOverride or is it legacy ? seeing that there is no specific documentation for kernels, people are bound to look at the nix code either way or use override out of habit. 
Btw I would be interested in your opinon over https://github.com/NixOS/nixpkgs/pull/31463 :)
