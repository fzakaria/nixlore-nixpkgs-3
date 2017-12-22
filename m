From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Fri, 22 Dec 2017 01:01:31 +0000
Message-ID: <32960.rc158411350@nixpkgs.nixlore.dev>
In-Reply-To: <32960.patch.0a80f2c0f428@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.patch.0a80f2c0f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r158411350
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -91,36 +118,112 @@ let
> [...]
>      };
>  
> -    console = mkOption {
> +    register = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Allow users to register on this server using a client and change passwords";
> +    };

Was this previously built in, or were the users unable to register over XMPP?
