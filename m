From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hologram: 8d86e3f -> d20d1c3
Date: Wed, 01 Feb 2017 17:53:08 +0000
Message-ID: <22348.rc98953533@nixpkgs.nixlore.dev>
In-Reply-To: <22348.patch.1d85e0bbab6a@nixpkgs.nixlore.dev>
References: <22348@nixpkgs.nixlore.dev> <22348.patch.1d85e0bbab6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22348#discussion_r98953533
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/hologram-agent.nix b/nixos/modules/services/security/hologram-agent.nix
> @@ -0,0 +1,50 @@
> [...]
> +        description = "Port for metadata service to listen on.";
> +      };
> +
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    boot.kernelModules = [ "dummy" ];

Hmm? What's up with this
