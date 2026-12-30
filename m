From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 21:19:29 +0000
Message-ID: <544657.rc5103178004@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102551302@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102551302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5103178004
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  isNixOS ? false,
> +  enableXWayland ? true,
> +  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
> +  systemd,
> +  trayEnabled ? systemdSupport,
> +}:
> +sway-unwrapped.overrideAttrs (
> +  finalAttrs: prevAttrs: {

Your reasoning doesn't matter. Your behavior is an active violation of our guidelines. That is simply not acceptable. Just: No. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#import-from-derivation
