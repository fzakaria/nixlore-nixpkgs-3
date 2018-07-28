From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Sat, 28 Jul 2018 03:00:16 +0000
Message-ID: <44134.rc205930672@nixpkgs.nixlore.dev>
In-Reply-To: <44134.r141305071@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.r141305071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r205930672
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,92 @@
> +{ config, lib, pkgs, ... }: with lib;
> +let
> +  cfg = config.services.iperf3;
> +
> +  api = {
> +    enable = mkEnableOption "iperf3 network throughput testing server";
> +    port = mkOption {
> +      type        = types.int;

You could use the newish `types.ints.u16` to prevent people trying to assign a port outside of the valid range (have seen people do this)
