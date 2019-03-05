From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Support additional listen parameters
Date: Tue, 05 Mar 2019 13:06:41 +0000
Message-ID: <56835.rc262488025@nixpkgs.nixlore.dev>
In-Reply-To: <56835.rc262303572@nixpkgs.nixlore.dev>
References: <56835@nixpkgs.nixlore.dev> <56835.rc262303572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56835#discussion_r262488025
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -31,6 +31,7 @@ with lib;
>          addr = mkOption { type = str;  description = "IP address.";  };
>          port = mkOption { type = int;  description = "Port number."; default = 80; };
>          ssl  = mkOption { type = bool; description = "Enable SSL.";  default = false; };
> +        extraParameters = mkOption { type = str; description = "Extra parameters of this listen directive."; default = null; example = "reuseport deferred"; };

Good point. Changed and rebased.
