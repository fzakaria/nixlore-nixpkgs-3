From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 21:12:34 +0000
Message-ID: <544657.rc5103116563@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102551302@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102551302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5103116563
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230211234._fm-B20affFoSuTNiEE5dIgBx4rF1WNfj4fjm4zvN68@z>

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

The idea is that forks that often merge upstream don't have to duplicate the upstream's `package.nix`. Keeping both files in sync is *sometimes* harder

I've managed both types of fork packages: those that duplicate the upstream's `package.nix` ([Equibop](https://github.com/NixOS/nixpkgs/blob/6aa5066df578684a2353bae6c31cabcf5ea3ffd3/pkgs/by-name/eq/equibop/package.nix#L23), a fork of [Vesktop](https://vesktop.dev/). https://github.com/NixOS/nixpkgs/pull/509523) and those that do it through an override ([libcava](https://github.com/NixOS/nixpkgs/blob/6aa5066df578684a2353bae6c31cabcf5ea3ffd3/pkgs/by-name/li/libcava/package.nix#L9), a fork/library for [cava](https://github.com/karlstav/cava)).

I actually prefer overrides, **if** the fork properly manages upstream changes. It removes a lot of repetition, and you get free fixes from the upstream derivation. If the build fails when someone updates `sway`, they can always ping the maintainers and ask to fix `scroll` or revert their changes in the downstream override.

But if the fork merges upstream changes irregularly and with huge gaps between merges, then `stdenv.mkDerivation` makes more sense, of course.

I am not familiar with `scroll`, I haven't used it yet, so I wouldn't judge the author. But I trust him because he has experience developing his [flake](https://github.com/Diax170/scroll-flake), and if it breaks too often, we can always change it. Migration from an override to a pure `stdenv.mkDerivation` is easy.

I understand how this can feel sketchy at first, but [there](https://github.com/NixOS/nixpkgs/blob/4a0394fea84e500f1404b9d951224f9dcd44822c/pkgs/by-name/_6/_64gram/package.nix#L8) [are](https://github.com/NixOS/nixpkgs/blob/4a0394fea84e500f1404b9d951224f9dcd44822c/pkgs/by-name/i3/i3-rounded/package.nix#L11) [already](https://github.com/NixOS/nixpkgs/blob/4a0394fea84e500f1404b9d951224f9dcd44822c/pkgs/by-name/i3/i3lock-blur/package.nix#L10) [examples](https://github.com/NixOS/nixpkgs/blob/1a05dfc4b78cb398830d254eedd1f21bac7ddd06/pkgs/by-name/qb/qbittorrent-enhanced/package.nix#L8) [of](https://github.com/NixOS/nixpkgs/blob/1a05dfc4b78cb398830d254eedd1f21bac7ddd06/pkgs/by-name/st/steelix/package.nix#L41) [such](https://github.com/NixOS/nixpkgs/blob/0e0c78725d7c50d832780ec2f8896b7c53f855db/pkgs/by-name/ch/chuckya/package.nix#L22) [packages](https://github.com/NixOS/nixpkgs/blob/1a05dfc4b78cb398830d254eedd1f21bac7ddd06/pkgs/by-name/ma/materia-theme-transparent/package.nix#L8) [in](https://github.com/NixOS/nixpkgs/blob/1a05dfc4b78cb398830d254eedd1f21bac7ddd06/pkgs/by-name/pi/picom-pijulius/package.nix#L9) [nixpkgs](https://github.com/NixOS/nixpkgs/blob/0e0c78725d7c50d832780ec2f8896b7c53f855db/pkgs/by-name/li/libfprint-tod/package.nix#L9) (each word is a separate package; I counted 27 and somewhere around 30 packages copy upstream's `package.nix` (=have 70% similarity with another package)).
