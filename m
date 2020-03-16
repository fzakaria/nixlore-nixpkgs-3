From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Mon, 16 Mar 2020 09:26:21 +0000
Message-ID: <50979.rc392881122@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r392881122
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -35,42 +46,41 @@ in {
> [...]
> +      type = types.path;
> +      example = "~/.config/redshift/redshift.conf";
> +      description = ''
> +        Configuration file for redshift. It is recommended to use the
> +        <option>settings</option> option instead.
> +        </para>
> +        <para>
> +        Setting this option will override any configuration file auto-generated

Shouldn't this be disallowed by assertion? Allowing a `settings` object that's going to have no effect since it's overridden adds potential for confusion but little value, doesn't it?
