From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 27 Nov 2018 18:56:26 +0000
Message-ID: <50979.rc236800811@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236079425@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236079425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236800811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -18,73 +18,14 @@ in {
> [...]
> -        type = types.str;
> -        default = "1";
> -        description = ''
> -          Screen brightness to apply during the day,
> -          between <literal>0.1</literal> and <literal>1.0</literal>.
> -        '';
> -      };
> -      night = mkOption {

I've chosen `mkRenamedOptionModule` in order to get people to migrate to the new configuration method in case the config file options change in a way that doesn't allow an alias in the future.
