From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Tue, 29 Dec 2026 23:38:18 +0000
Message-ID: <592824.rc5092416176@nixpkgs.nixlore.dev>
In-Reply-To: <592824.rc5055705750@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.rc5055705750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r5092416176
X-GitHub-Login: rhendric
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

Nah, `toKeyValue` wouldn't add much here, since it doesn't handle list values by default unless you're using the duplicate keys feature.
