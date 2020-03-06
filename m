From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-mikrotik-exporter: init
Date: Fri, 06 Mar 2020 09:39:13 +0000
Message-ID: <81857.rc388801166@nixpkgs.nixlore.dev>
In-Reply-To: <81857.rc388784142@nixpkgs.nixlore.dev>
References: <81857@nixpkgs.nixlore.dev> <81857.rc388784142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81857#discussion_r388801166
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix b/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "mikrotik-exporter";
> +  version = "20200210-${stdenv.lib.strings.substring 0 7 src.rev}";

@Ma27 oh thanks for noticing, I wasn't aware of that issue :+1:
