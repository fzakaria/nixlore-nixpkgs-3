From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.22.2 -> 1.22.2-unstable-2026-12-28, add darwin support
Date: Tue, 29 Dec 2026 11:44:13 +0000
Message-ID: <608778.rc5085344039@nixpkgs.nixlore.dev>
In-Reply-To: <608778.patch.830d234e8e3e@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev> <608778.patch.830d234e8e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778#discussion_r5085344039
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229114413.yaAdpjZ1tXIePyml9edafgH7fXc2swXj5OIYAwWoB7o@z>

> diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
> @@ -38,8 +38,8 @@ lib.extendMkDerivation {
>        ## Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
>        normalizeCore ? true,
>        ## Whether to include a wrapper script which launches this core with RetroArch
> -      ## Off on darwin, where retroarch-bare is broken
> -      includeRetroArch ? !stdenv.hostPlatform.isDarwin,
> +      ## Off by default, it makes the core rebuild with every retroarch-bare update
> +      includeRetroArch ? false,

IMO, since we are already setting this to false and we are already declaring a workaround in the release notes, my opinion is to remove this and all the logic to wrap the cores. This will simplify the code and make it easier to maintain in the future.
