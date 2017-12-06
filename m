From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddate: make multi-platform
Date: Wed, 06 Dec 2017 12:15:25 +0000
Message-ID: <32382.rc155219890@nixpkgs.nixlore.dev>
In-Reply-To: <32382.patch.337c0f7083d6@nixpkgs.nixlore.dev>
References: <32382@nixpkgs.nixlore.dev> <32382.patch.337c0f7083d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32382#discussion_r155219890
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ddate/default.nix b/pkgs/tools/misc/ddate/default.nix
> @@ -15,6 +15,6 @@ stdenv.mkDerivation {
>      description = "Discordian version of the date program";
>      license = stdenv.lib.licenses.publicDomain;
>      maintainers = with stdenv.lib.maintainers; [kovirobi];
> -    platforms = with stdenv.lib.platforms; linux;
> +    platforms = with stdenv.lib.platforms; linux ++ darwin;

Looking at the `ddate` code this should probably be `platforms.all`
