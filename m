From: "joelthompson" <joelthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 14:39:07 +0000
Message-ID: <27508.rc128533881@nixpkgs.nixlore.dev>
In-Reply-To: <27508.rc128430807@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev> <27508.rc128430807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#discussion_r128533881
X-GitHub-Login: joelthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/exhibitor.nix b/nixos/modules/services/misc/exhibitor.nix
> @@ -0,0 +1,361 @@
> [...]
> +        default = 8080;
> +        description = ''
> +          The port for exhibitor to listen on and communicate with other exhibitors.
> +        '';
> +      };
> +      baseDir = mkOption {
> +        type = types.str;
> +        default = "/var/exhibitor";

There is none, as far as I can tell. They just tell you to download it and run it somewhere. See, e.g., [this wiki page](https://github.com/soabase/exhibitor/wiki/Installing):

> For the standalone version, copy exhibitor-xxx.jar to each server running ZooKeeper server. Use init.d or something similar to enable auto-run of Exhibitor.
