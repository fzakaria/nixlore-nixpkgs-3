From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dnscrypt-proxy2: init
Date: Tue, 28 Jan 2020 03:15:23 +0000
Message-ID: <78543.rc371592420@nixpkgs.nixlore.dev>
In-Reply-To: <78543.patch.92d689d66bf6@nixpkgs.nixlore.dev>
References: <78543@nixpkgs.nixlore.dev> <78543.patch.92d689d66bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78543#discussion_r371592420
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -38,7 +38,7 @@ in
>          Path to TOML config file. See: <link xlink:href="https://github.com/DNSCrypt/dnscrypt-proxy/blob/master/dnscrypt-proxy/example-dnscrypt-proxy.toml"/>
>        '';
>        example = literalExample "/etc/dnscrypt-proxy/dnscrypt-proxy.toml";
> -      type = types.nullOr types.path;
> +      type = types.path;

Wouldn't it be null if one chose not to use this optional setting?
