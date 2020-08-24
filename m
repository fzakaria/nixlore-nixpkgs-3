From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Mon, 24 Aug 2020 15:08:45 +0000
Message-ID: <83904.rc475686733@nixpkgs.nixlore.dev>
In-Reply-To: <83904.rc401825194@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.rc401825194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r475686733
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -15,38 +15,38 @@ let
>    commonOptions = {
>      hourly = mkOption {
>        description = "Number of hourly snapshots.";
> -      type = types.ints.unsigned;
> -      default = 48;
> +      type = with types; nullOr ints.unsigned;
> +      default = null;

Agree, when reading the nixos docmentation, `null` can be confusing. I'd rather like having an explicit default.
