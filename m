From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pelican-panel: update + pelican-wings: update
Date: Fri, 11 Dec 2026 12:38:04 +0000
Message-ID: <600723.rc4887778441@nixpkgs.nixlore.dev>
In-Reply-To: <600723.rc4886919726@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev> <600723.rc4886919726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723#discussion_r4887778441
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211123804.GxMg1K_-eiBWmPr96jS_78-IYR2dqzH87Mk4HCd18bo@z>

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

Well it would be useful so the user can manually override the php version, but I guess if really needed that can be overlayed (i.e. for security patches)
