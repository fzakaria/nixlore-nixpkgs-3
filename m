From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kibana: add passwordFile option (#24288)
Date: Sun, 22 Oct 2017 10:41:20 +0000
Message-ID: <30662.rc146127792@nixpkgs.nixlore.dev>
In-Reply-To: <30662.patch.268325ee89e1@nixpkgs.nixlore.dev>
References: <30662@nixpkgs.nixlore.dev> <30662.patch.268325ee89e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30662#discussion_r146127792
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/kibana.nix b/nixos/modules/services/search/kibana.nix
> @@ -182,10 +188,22 @@ in {
> [...]
> +      in ''
> +        cp -f ${cfgFile} ${cfgFileRun}
> +        ${optionalString (cfg.elasticsearch.passwordFile == null) ''
> +          sed -e 's,"password":"PASSWORD_REPLACED_PRESTART"\,,,g' -i ${cfgFileRun}
> +        ''}
> +        ${optionalString (cfg.elasticsearch.passwordFile != null) ''
> +          ELASTIC_PASSWORD=$(head -n1 ${cfg.elasticsearch.passwordFile})
> +          sed -e "s,PASSWORD_REPLACED_PRESTART,$ELASTIC_PASSWORD,g" -i ${cfgFileRun}

This fails if there are special characters like `"` in the password. Is there a better approach?
