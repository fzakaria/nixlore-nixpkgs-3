From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Fri, 25 Dec 2026 15:08:35 +0000
Message-ID: <592824.rc5055705750@nixpkgs.nixlore.dev>
In-Reply-To: <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r5055705750
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225150835.bUGBUYw3v8K6vnQdfkkMdYI4wpT6XlooVtrFVRmEtjU@z>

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
