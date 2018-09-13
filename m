From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 15:07:30 +0000
Message-ID: <46607.rc217421109@nixpkgs.nixlore.dev>
In-Reply-To: <46607.r155127334@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev> <46607.r155127334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#discussion_r217421109
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sickbeard.nix b/nixos/modules/services/networking/sickbeard.nix
> @@ -0,0 +1,79 @@
> [...]
> +    };
> +
> +    users.groups.sickbeard = {
> +      gid = config.ids.gids.sickbeard;
> +    };
> +
> +    systemd.services.sickbeard = {
> +        description = "sickbeard server";

According to #45638:

"I don't remember where we have that documented, but service descriptions should be upper-case-first for every word."
