From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/elastic-apm-server: init
Date: Fri, 29 Mar 2019 16:23:31 +0000
Message-ID: <57995.rc270483546@nixpkgs.nixlore.dev>
In-Reply-To: <57995.rc268290583@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev> <57995.rc268290583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995#discussion_r270483546
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/beats/lib.nix b/nixos/modules/services/logging/beats/lib.nix
> @@ -0,0 +1,145 @@
> [...]
> +        directory ="${cfg.package}/share/kibana";
> +      };
> +    };
> +
> +    beatConfig = foldl' recursiveUpdate {} [
> +      (mkCommonBeatConfig cfg)
> +      (mkBeatConfig cfg)
> +      cfg.extraConfig

Have opened an RFC since then for that: NixOS/rfcs#42
