From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Thu, 06 Feb 2020 09:52:29 +0000
Message-ID: <74316.rc375735465@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc369824869@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc369824869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r375735465
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -87,16 +194,30 @@ let
>      let base = {
>        text = ''
>          [Exec]
> +        ${let env = def.environment;
> +          in concatMapStrings (n:
> +            let s = optionalString (env."${n}" != null)
> +              "Environment=${builtins.toJSON "${n}=${env.${n}}"}\n";

`toKeyValue` has a bit different behavior... But I could find simplified form in other code locations. Thanks!
