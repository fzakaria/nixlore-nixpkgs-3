From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pelican-panel: update + pelican-wings: update
Date: Fri, 11 Dec 2026 11:17:49 +0000
Message-ID: <600723.rc4886919726@nixpkgs.nixlore.dev>
In-Reply-To: <600723.patch.0c161dd1a0d6@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev> <600723.patch.0c161dd1a0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723#discussion_r4886919726
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211111749.YhkRej1YT9Z-a0kht2rVjP_KuKtXvaOkLvUgGmx8D-0@z>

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

Should this be just `php.buildComposerProject2` and then you specify the php version separately? The nixpkgs manual implies that you can set the `php` attribute in order to specify it's version instead of like this, but I'm wondering if you *should*, if that makes sense?
