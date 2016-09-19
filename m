From: "TvoroG" <TvoroG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: init at 2016-09-12
Date: Mon, 19 Sep 2016 18:33:57 +0000
Message-ID: <18751.rc79458573@nixpkgs.nixlore.dev>
In-Reply-To: <18751.rc79319369@nixpkgs.nixlore.dev>
References: <18751@nixpkgs.nixlore.dev> <18751.rc79319369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18751#discussion_r79458573
X-GitHub-Login: TvoroG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtlwifi_new/default.nix b/pkgs/os-specific/linux/rtlwifi_new/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The newest Realtek rtlwifi codes";
> +    homepage = "https://github.com/lwfinger/rtlwifi_new";
> +    platforms = with platforms; linux;
> +    maintainers = with maintainers; [ tvorog ];
> +    priority = -1;

Can you suggest how to resolve collision problem with default linux module? I can just change module path to `"$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless/rtlwifi"` but then how to tell linux to load it during boot time? how to put module path to `modules.dep` file, which is generated [here ](https://github.com/NixOS/nixpkgs/blob/ba50fd71700bf796ea2339115733ca5a850015ea/pkgs/os-specific/linux/kmod/aggregator.nix#L20)?
