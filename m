From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 09 Apr 2020 16:12:21 +0000
Message-ID: <79840.rc406317072@nixpkgs.nixlore.dev>
In-Reply-To: <79840.rc406279395@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev> <79840.rc406279395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#discussion_r406317072
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -433,6 +441,15 @@ in
> [...]
>      };
> 
> +    reverseProxy = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        In case when running behind a reverse proxy, controls whether headers
> +        like <literal>X-Real-Ip</literal> are accepted.

I just copied the text from their docs: https://oauth2-proxy.github.io/oauth2-proxy/configuration. I'll try to rewrite it to make it more understandable.
