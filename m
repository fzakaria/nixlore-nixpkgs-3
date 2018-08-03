From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Fri, 03 Aug 2018 00:34:00 +0000
Message-ID: <44340.rc207413622@nixpkgs.nixlore.dev>
In-Reply-To: <44340.r143021715@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev> <44340.r143021715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#discussion_r207413622
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/curator.nix b/nixos/modules/services/search/curator.nix
> @@ -0,0 +1,93 @@
> [...]
> +      name = "config.yaml";
> +      text = ''
> +        ---
> +        # Remember, leave a key empty if there is no value.  None will be a string,
> +        # not a Python "NoneType"
> +        client:
> +          hosts: ${builtins.toJSON cfg.hosts}
> +          port: 9200

Shouldn't the port also be configurable? We should probably default it to [services.elasticsearch.port](https://github.com/NixOS/nixpkgs/blob/72f3a5cf5ce77ac8c4d431f104e06fe94cdf7366/nixos/modules/services/search/elasticsearch.nix#L72).
