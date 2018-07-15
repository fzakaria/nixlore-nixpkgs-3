From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Sun, 15 Jul 2018 22:33:23 +0000
Message-ID: <43308.rc202556722@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202556722
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -0,0 +1,118 @@
> [...]
> +      default = "/var/lib/hydron";
> +      description = "Location where hydron runs.";
> +    };
> +
> +    listenAddress = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = "Listen on a specific IP address and port.";

Can you add an explanation of which format this is expected to be in? `<ip>:<port>` I assume?
