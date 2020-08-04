From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Tue, 04 Aug 2020 15:03:37 +0000
Message-ID: <48740.rc465119257@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc464449500@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc464449500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r465119257
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,131 @@
> [...]
> +          default = false;
> +          description = ''
> +            Open ports in the firewall for the Mirakurun web interface.
> +          '';
> +        };
> +
> +        extraConfig = mkOption {
> +          type = types.attrs;

Cool! I've replaced `extraConfig` with `serverSettings` to make use of this feature.
