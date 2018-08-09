From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-node-exporter: work around prometheus/node_exporter#870
Date: Thu, 09 Aug 2018 20:33:58 +0000
Message-ID: <44824.rc209069555@nixpkgs.nixlore.dev>
In-Reply-To: <44824.patch.c2839a8e1f83@nixpkgs.nixlore.dev>
References: <44824@nixpkgs.nixlore.dev> <44824.patch.c2839a8e1f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44824#discussion_r209069555
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGo19Package, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGo19Package rec {

Can you please add a comment with a reference to the upstream bug ?
