From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Fri, 25 Dec 2026 15:08:35 +0000
Message-ID: <592824.rc5055705750@nixpkgs.nixlore.dev>
In-Reply-To: <592824.patch.66d87942ef27@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.patch.66d87942ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r5055705750
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
> @@ -7,6 +7,36 @@
>  
>  let
>    cfg = config.programs.ccache;
> +
> +  ccacheConfigFile = "${pkgs.writeText "ccache.conf" (
> +    lib.concatMapAttrsStringSep "\n" renderConfigOption (lib.filterAttrs (_: v: v != [ ]) cfg.settings)
> +  )}";
> +  renderConfigOption = name: value: "${name} = ${genericToString value}";

Would it be better to switch to `lib.generators.toKeyValue`?
