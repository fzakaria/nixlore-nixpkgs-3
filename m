From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: log to systemd journal, expose wrapper
Date: Wed, 24 Apr 2019 01:33:22 +0000
Message-ID: <50333.rc277927871@nixpkgs.nixlore.dev>
In-Reply-To: <50333.patch.7a36c96b16c1@nixpkgs.nixlore.dev>
References: <50333@nixpkgs.nixlore.dev> <50333.patch.7a36c96b16c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50333#discussion_r277927871
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -251,19 +273,13 @@ in
>        after       = [ "network-online.target "];
>  
>        serviceConfig = {
> -        Type      = "forking";
> +        Type      = "simple";

Simple is the default type so this isn't actually necessary.
