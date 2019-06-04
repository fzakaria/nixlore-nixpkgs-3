From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Tue, 04 Jun 2019 14:32:19 +0000
Message-ID: <60500.rc290328241@nixpkgs.nixlore.dev>
In-Reply-To: <60500.patch.0a59be7136db@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.patch.0a59be7136db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290328241
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
> @@ -0,0 +1,770 @@
> [...]
> +  };
> +
> +  optionToArgs = opt : v   : optional (v != null)  ''--${opt}="${toString v}"'';
> +  flagToArgs   = opt : v   : optional v            ''--${opt}'';
> +  listToArgs   = opt : vs  : map               (v: ''--${opt}="${v}"'') vs;
> +  attrsToArgs  = opt : kvs : mapAttrsToList (k: v: ''--${opt}=${k}=\"${v}\"'') kvs;
> +
> +  mkParamDef = type : default : description : mkParam type (description + ''

I'm not really sure about the space before the column. Although this does look nice, I have not seen many examples of it.
