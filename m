From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/trac: init
Date: Thu, 14 Nov 2019 02:00:17 +0000
Message-ID: <72729.rc346094877@nixpkgs.nixlore.dev>
In-Reply-To: <72729.patch.f3b8d9bae358@nixpkgs.nixlore.dev>
References: <72729@nixpkgs.nixlore.dev> <72729.patch.f3b8d9bae358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72729#discussion_r346094877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trac.nix b/nixos/modules/services/web-apps/trac.nix
> @@ -0,0 +1,79 @@
> [...]
> +          description = ''
> +            Listen port for Trac.
> +          '';
> +        };
> +      };
> +
> +      dataDir = mkOption {
> +        default = "/var/lib/trac";

This option should be removed as it doesn't work properly. Systemd can't handle directories outside `/var/lib` (which is why you only need to pass it the last part of the path with `baseNameOf`)
