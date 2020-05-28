From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Thu, 28 May 2020 07:42:34 +0000
Message-ID: <85842.rc431642013@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc430679783@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc430679783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r431642013
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/whitebophir.nix b/nixos/modules/services/web-apps/whitebophir.nix
> @@ -0,0 +1,54 @@
> [...]
> +      after       = [ "network.target" ];
> +      environment = {
> +        PORT            = "${toString cfg.port}";
> +        WBO_HISTORY_DIR = "/var/lib/whitebophir";
> +      };
> +
> +      serviceConfig = {
> +        Type           = "simple";

Thanks, fixed in next push.
