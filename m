From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-nginx-exporter: switch to official version & general prometheus-exporters cleanup
Date: Fri, 19 Jul 2019 18:56:23 +0000
Message-ID: <65088.rc305485147@nixpkgs.nixlore.dev>
In-Reply-To: <65088.rc305484725@nixpkgs.nixlore.dev>
References: <65088@nixpkgs.nixlore.dev> <65088.rc305484725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65088#discussion_r305485147
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -73,7 +74,7 @@ let
>        exporterTest = ''
>          waitForUnit("prometheus-bind-exporter.service");
>          waitForOpenPort(9119);
> -        succeed("curl -sSf http://localhost:9119/metrics" | grep -q 'bind_query_recursions_total 0');
> +        succeed("curl -sSf http://localhost:9119/metrics | grep -q 'bind_query_recursions_total 0'");

yep :)
