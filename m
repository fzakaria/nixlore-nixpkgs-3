From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 26 May 2020 20:11:26 +0000
Message-ID: <85842.rc430679783@nixpkgs.nixlore.dev>
In-Reply-To: <85842.patch.46292d7f861b@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.patch.46292d7f861b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r430679783
X-GitHub-Login: aanderse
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

This is the default and could be omitted. Either way.
