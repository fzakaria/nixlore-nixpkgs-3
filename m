From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: disable telemetry
Date: Tue, 25 Jun 2019 20:22:02 +0000
Message-ID: <63697.rc297376262@nixpkgs.nixlore.dev>
In-Reply-To: <63697.rc296718933@nixpkgs.nixlore.dev>
References: <63697@nixpkgs.nixlore.dev> <63697.rc296718933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63697#discussion_r297376262
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -16,9 +16,13 @@ buildGoModule rec {
> [...]
> -      -X github.com/mholt/caddy/caddy/caddymain.gitTag=v${version}
> +  buildFlagsArray = [
> +    "-ldflags=" "-w -s -X github.com/mholt/caddy/caddy/caddymain.gitTag=v${version}"
> +  ];
> +
> +  preBuild = ''
> +    substituteInPlace caddy/caddymain/run.go \
> +      --replace "var EnableTelemetry = true" "var EnableTelemetry = false"

also nitpick: `var EnableTelemetry = false` is the same as `var EnableTelemetry bool`.
