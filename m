From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Tue, 09 Oct 2018 11:31:58 +0000
Message-ID: <42838.rc223661919@nixpkgs.nixlore.dev>
In-Reply-To: <42838.patch.461cb3f9ed4e@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.patch.461cb3f9ed4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r223661919
X-GitHub-Login: infinisil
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

Is there something missing here? (After the `:`)
