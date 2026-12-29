From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.22.2 -> 1.22.2-unstable-2026-12-28, add darwin support
Date: Tue, 29 Dec 2026 12:52:38 +0000
Message-ID: <608778.rc5085981287@nixpkgs.nixlore.dev>
In-Reply-To: <608778.rc5085344039@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev> <608778.rc5085344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778#discussion_r5085981287
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229125238.L16oUV_dJeGu-VQe-lvyxOz97JyMegeTkMLWjMNxAug@z>

> diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
> @@ -38,8 +38,8 @@ lib.extendMkDerivation {
>        ## Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
>        normalizeCore ? true,
>        ## Whether to include a wrapper script which launches this core with RetroArch
> -      ## Off on darwin, where retroarch-bare is broken
> -      includeRetroArch ? !stdenv.hostPlatform.isDarwin,
> +      ## Off by default, it makes the core rebuild with every retroarch-bare update
> +      includeRetroArch ? false,

Makes sense, the launcher was just a shortcut for the workaround in the release notes and the code is simpler now. Done in a separate commit so it is easier to reference later if needed, thanks.
