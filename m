From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.3 -> 0.9.4
Date: Fri, 03 Mar 2017 01:29:49 +0000
Message-ID: <23338.rc104072065@nixpkgs.nixlore.dev>
In-Reply-To: <23338.patch.c4d2d2973ea1@nixpkgs.nixlore.dev>
References: <23338@nixpkgs.nixlore.dev> <23338.patch.c4d2d2973ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23338#discussion_r104072065
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -66,13 +66,10 @@ in {
> [...]
> -          Optionally pass raw master.cfg file as string.
> -          Other options in this configuration will be ignored.
> -        '';
> +        type = types.path;
> +        description = "Optionally pass master.cfg path. Other options in this configuration will be ignored.";
>          default = null;
> -        example = "BuildmasterConfig = c = {}";
> +        example = /etc/nixos/buildbot/master.cfg;

You'll want this to be quoted if it's an example, otherwise Nix will try to find this file when it evaluates the example (mostly when we build documentation)
