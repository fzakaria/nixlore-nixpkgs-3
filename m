From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Thu, 02 Aug 2018 13:42:38 +0000
Message-ID: <44276.rc207229861@nixpkgs.nixlore.dev>
In-Reply-To: <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r207229861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/influxgraph/default.nix b/pkgs/development/python-modules/influxgraph/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.moduleName = "influxgraph.InfluxDBFinder";
> +
> +  meta = with stdenv.lib; {
> +    description = "InfluxDB storage plugin for Graphite-API";
> +    homepage = https://github.com/InfluxGraph/influxgraph;
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

I think this can be dropped. Or is it needed?
