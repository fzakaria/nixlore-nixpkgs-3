From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Sun, 15 Mar 2020 15:02:01 +0000
Message-ID: <80113.rc392682081@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r392682081
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
> @@ -0,0 +1,45 @@
> [...]
> +        oneOf [bool str (listOf bool) (listOf str)]
> +      );
> +
> +    };
> +    whitelist = mkOption {
> +      description = "List of hosts to allow";
> +      default = "";
> +      type = types.lines;

What's the format of this option? This should be documented in the description. Also could there be a more appropriate type for this than just `lines`?
