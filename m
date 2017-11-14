From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp: makes linux_mptcp.override works
Date: Tue, 14 Nov 2017 11:07:49 +0000
Message-ID: <31596.rc150802611@nixpkgs.nixlore.dev>
In-Reply-To: <31596.rc150497036@nixpkgs.nixlore.dev>
References: <31596@nixpkgs.nixlore.dev> <31596.rc150497036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31596#discussion_r150802611
X-GitHub-Login: layus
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

Really no idea... You could get more info by blame'ing on original kernels.
