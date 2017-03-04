From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undmg: 1.0.2 -> 1.0.3
Date: Sat, 04 Mar 2017 09:54:18 +0000
Message-ID: <23462.rc104284802@nixpkgs.nixlore.dev>
In-Reply-To: <23462.patch.d12df18235ce@nixpkgs.nixlore.dev>
References: <23462@nixpkgs.nixlore.dev> <23462.patch.d12df18235ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23462#discussion_r104284802
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/undmg/default.nix b/pkgs/tools/archivers/undmg/default.nix
> @@ -1,27 +1,27 @@
> [...]
> -  meta = {
> +  meta = with stdenv.lib; {
>      homepage = https://github.com/matthewbauer/undmg;
>      description = "Extract a DMG file";
> -    license = stdenv.lib.licenses.gpl3;
> -    platforms = stdenv.lib.platforms.all;
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

You can add me to the maintainers, and perhaps also @matthewbauer since it's his package.
