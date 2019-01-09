From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 09 Jan 2019 07:25:10 +0000
Message-ID: <42838.rc246279747@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc223661919@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc223661919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r246279747
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/kernel.nix b/pkgs/test/kernel.nix
> @@ -0,0 +1,53 @@
> [...]
> +  mandatoryVsOptionalConfig = mkMerge [
> +    { USB_DEBUG = option yes;}
> +    { USB_DEBUG = yes;}
> +  ];
> +
> +  freeformConfig = mkMerge [
> +    { MMC_BLOCK_MINORS = freeform "32"; } # same as default, won't trigger any error
> +    { MMC_BLOCK_MINORS = freeform "64"; } # will trigger an error but the message is not great:

originally I had put the error. I removed the ":"
