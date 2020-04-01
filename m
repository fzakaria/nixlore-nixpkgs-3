From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 01 Apr 2020 18:33:32 +0000
Message-ID: <83904.rc401825194@nixpkgs.nixlore.dev>
In-Reply-To: <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r401825194
X-GitHub-Login: lopsided98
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

Good catch here. This was changed from using null defaults late in the review cycle for the original PR (https://github.com/NixOS/nixpkgs/pull/72060#issuecomment-583912497) and I didn't consider the side effects.

cc @Infinisil
