From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Thu, 17 May 2018 10:28:15 +0000
Message-ID: <39142.rc188910719@nixpkgs.nixlore.dev>
In-Reply-To: <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r188910719
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -229,15 +229,19 @@ in {
>              source = mkOption {
>                type = types.path;
>                description = ''
> -                A script.
> +                Path to the hook script. Beware of the networkmanager dispatcher
> +                service PATH (coreutils/iproute are available).

First sentence is fine. Second is redundant I think (it would be rather unexpected to NOT have coreutils available). Probably can be merged with description of `type` if it turns out that `type` option isn't actually supported.
