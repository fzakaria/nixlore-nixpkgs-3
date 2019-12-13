From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 13 Dec 2019 08:33:15 +0000
Message-ID: <72060.rc357532708@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc357450739@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc357450739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r357532708
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,193 @@
> [...]
> +          ExecStart = lib.escapeShellArgs ([
> +            "${pkgs.sanoid}/bin/sanoid"
> +            "--cron"
> +            "--configdir=${configDir}"
> +          ] ++ cfg.extraArgs);
> +          User = cfg.user;
> +        };
> +        environment.TZ = "UTC";

It's to prevent issues around daylight saving times, but I don't know what the default would be (how would it behave with default or unset TZ? Does it inherit system TZ?)
