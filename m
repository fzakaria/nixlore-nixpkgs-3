From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 22 Jan 2020 21:54:10 +0000
Message-ID: <74316.rc369824869@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r369824869
X-GitHub-Login: Ma27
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

I guess that at least some of those key-value generators could be simplified by using `lib.generators.toKeyValue`.
