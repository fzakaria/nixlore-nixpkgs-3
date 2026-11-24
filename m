From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Tue, 24 Nov 2026 17:38:19 +0000
Message-ID: <565378.rc4684065621@nixpkgs.nixlore.dev>
In-Reply-To: <565378.rc4115643045@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.rc4115643045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4684065621
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124173819.SX5U5vFBcZbW6Na2yHynmtXTWGtS4EQ4ISmOJDsrC_4@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +    autoStart = lib.mkOption {
> +      description = ''
> +        Whether to start ds4-server automatically at boot.
> +        Set to false to only start it on demand via `systemctl start ds4-server`.
> +      '';
> +      default = true;
> +      type = lib.types.bool;
> +    };

completely right, this is just an artifact from it being in my own nixos config
