From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-mikrotik-exporter: init
Date: Fri, 06 Mar 2020 09:22:48 +0000
Message-ID: <81857.rc388792709@nixpkgs.nixlore.dev>
In-Reply-To: <81857.rc388784142@nixpkgs.nixlore.dev>
References: <81857@nixpkgs.nixlore.dev> <81857.rc388784142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81857#discussion_r388792709
X-GitHub-Login: Ma27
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

The `-unstable-` infix should be part of `(p)name` because repology: #68518
