From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znc: open firewall with configured port
Date: Sun, 10 Sep 2017 10:43:28 +0000
Message-ID: <29171.rc137946110@nixpkgs.nixlore.dev>
In-Reply-To: <29171.rc137942989@nixpkgs.nixlore.dev>
References: <29171@nixpkgs.nixlore.dev> <29171.rc137942989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29171#discussion_r137946110
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
> @@ -350,6 +350,8 @@ in
>  
>    config = mkIf cfg.enable {
>  
> +    networking.firewall.allowedTCPPorts = [ cfg.port ];

That makes sense. I've added an `openFirewall` option like the one in the Redis configuration.
