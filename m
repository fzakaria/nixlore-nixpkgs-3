From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ntp subsystem tweaks
Date: Thu, 12 Sep 2019 06:17:27 +0000
Message-ID: <68516.rc323571050@nixpkgs.nixlore.dev>
In-Reply-To: <68516.patch.687e766dfb8e@nixpkgs.nixlore.dev>
References: <68516@nixpkgs.nixlore.dev> <68516.patch.687e766dfb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68516#discussion_r323571050
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -115,7 +116,7 @@ in
>  
>          unitConfig.ConditionCapability = "CAP_SYS_TIME";
>          serviceConfig =
> -          { Type = "forking";
> +          { Type = "simple";

is that because chrony won't fork ?
