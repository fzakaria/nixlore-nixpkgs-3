From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow setting timezone via timedatectl
Date: Mon, 17 Jul 2017 17:21:19 +0000
Message-ID: <26608.rc127768659@nixpkgs.nixlore.dev>
In-Reply-To: <26608.patch.6e9d506f5fd4@nixpkgs.nixlore.dev>
References: <26608@nixpkgs.nixlore.dev> <26608.patch.6e9d506f5fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26608#discussion_r127768659
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/timezone.nix b/nixos/tests/timezone.nix
> @@ -0,0 +1,51 @@
> +{
> +  timezone-static = import ./make-test.nix ({ pkgs, ... }: {
> +    name = "timezone-static";
> +    meta.maintainers = with pkgs.lib.maintainers; [ lheckemann ];
> +
> +    machine = {
> +      time.timeZone = "Europe/Amsterdam";
> +      systemd.package = pkgs.callPackage ../../pkgs/os-specific/linux/systemd {};

Should this not be the default anyway?
