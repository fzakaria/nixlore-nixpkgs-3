From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pelican-panel: update + pelican-wings: update
Date: Fri, 11 Dec 2026 12:19:08 +0000
Message-ID: <600723.rc4887569608@nixpkgs.nixlore.dev>
In-Reply-To: <600723.rc4886919726@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev> <600723.rc4886919726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723#discussion_r4887569608
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211121908.MdikKwyq7txpQ-HvIhAfhWEyuXGQ9TtigpmEdZEhlpQ@z>

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -5,47 +5,29 @@
> [...]
> -  stdenvNoCC,
>    yarnConfigHook,
> -  nix-update-script,
>    dataDir ? "/var/lib/pelican-panel",
>    enablePlugins ? false,
>  }:
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +php85.buildComposerProject2 (finalAttrs: {

I think the way how it is now should be fine. I don't see any aspect, why you have to use `php.buildComposerProject2` instead of `php85.buildComposerProject2`
