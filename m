From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 20:08:52 +0000
Message-ID: <544657.rc5102551302@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.5e74bf3cf04d@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.5e74bf3cf04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5102551302
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230200852.oMQA6tUfbn0Urc7uDrdMsIWQxs-fXRP_M6jrRabOFRQ@z>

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

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
??? You’re coming up with an entirely new derivation. I have no idea how you arrived at that—it’s complete nonsense. That is absolutely not acceptable. It wouldn’t pass with any other reviewer, either.
