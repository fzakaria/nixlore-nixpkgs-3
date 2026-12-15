From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Tue, 15 Dec 2026 01:54:51 +0000
Message-ID: <602453.rc4923105580@nixpkgs.nixlore.dev>
In-Reply-To: <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev> <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#discussion_r4923105580
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/minkipc.nix b/nixos/modules/services/hardware/minkipc.nix
> @@ -0,0 +1,109 @@
> [...]
> +            "/var/lib/tee"
> +            "/var/lib/qtee_supplicant"
> +          ];
> +        };
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [

The newer `systemd.tmpfiles.settings` option should be used here.
