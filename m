From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: Reduce the start rate limit interval from 10 to 3 seconds
Date: Mon, 28 Nov 2016 03:11:56 +0000
Message-ID: <20222.rc89712878@nixpkgs.nixlore.dev>
In-Reply-To: <20222.patch.e8ea17d0f2ce@nixpkgs.nixlore.dev>
References: <20222@nixpkgs.nixlore.dev> <20222.patch.e8ea17d0f2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20222#discussion_r89712878
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -84,6 +84,7 @@ in
>              serviceConfig = {
>                Type = "oneshot";
>                RemainAfterExit = true;
> +              StartLimitIntervalSec = 3;

This should probably be a configuration option.
