From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 01 Apr 2020 20:58:45 +0000
Message-ID: <83904.rc401905333@nixpkgs.nixlore.dev>
In-Reply-To: <83904.rc401825097@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.rc401825097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r401905333
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -56,22 +56,12 @@ let
> [...]
> -      autosnap = mkDefault config.autosnap;
> +      default = {};
>      };
>    };
>  
>    datasetOptions = {
> -    useTemplate = mkOption {
> +    use_template = mkOption {

Right, I'm adding a changelog entry. When the option is just a mapping to an upstream option I find it confusing to introduce a different name and introduce a ˋdescriptionˋ to say so. However having an explicit option has a great added value when it comes to type checking. Here, the sophisticated type around ˋuse_templateˋ is quite impressive/useful. So I would keep those explicit options, just maybe rename ˋsettingsˋ to ˋextraConfˋ to clarify its purpose.
