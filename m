From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/elastic-apm-server: init
Date: Fri, 22 Mar 2019 18:27:26 +0000
Message-ID: <57995.rc268290583@nixpkgs.nixlore.dev>
In-Reply-To: <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev> <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995#discussion_r268290583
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

Since you're already doing something like that, I really suggest you do this instead: https://github.com/Infinisil/rfcs/blob/nixos-config/rfcs/0000-nixos-config.md#detailed-design, which will have a bunch of advantages

(ping @aanderse)
