From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irker: init at 2017-02-12
Date: Thu, 16 Mar 2017 22:23:53 +0000
Message-ID: <23963.rc106546033@nixpkgs.nixlore.dev>
In-Reply-To: <23963.patch.2807d75dca31@nixpkgs.nixlore.dev>
References: <23963@nixpkgs.nixlore.dev> <23963.patch.2807d75dca31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23963#discussion_r106546033
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/irkerd.nix b/nixos/modules/services/misc/irkerd.nix
> @@ -0,0 +1,67 @@
> [...]
> +      description = "Nick to use for irker";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.irkerd = {
> +      description = "Internet Relay Chat (IRC) notification daemon";
> +      requires = [ "network.target" ];

I think it makes sense to do `after` instead, potentially you also might want to consider using `network-online.target` depending on what the desired semantics are.
