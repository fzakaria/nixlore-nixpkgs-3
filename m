From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Tue, 22 Aug 2017 18:43:17 +0000
Message-ID: <28476.rc134568405@nixpkgs.nixlore.dev>
In-Reply-To: <28476.patch.3ba09a8e2c4e@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.patch.3ba09a8e2c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134568405
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.airsonic = {
> +      description = "Personal media streamer";

Please capitalize systemd service descriptions. Personal suggestion: "Airsonic Media Server".
