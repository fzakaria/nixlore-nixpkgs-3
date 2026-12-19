From: "vorburger" <vorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Sat, 19 Dec 2026 18:01:08 +0000
Message-ID: <381814.c7871981780@nixpkgs.nixlore.dev>
In-Reply-To: <381814@nixpkgs.nixlore.dev>
References: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814#issuecomment-7871981780
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I agree with the distinction you're making:

We could simply leave channel-based setups unchanged, at least for now - yet still improve things for Flake-based systems already?

IMHO, for flake-based systems, `--sudo` really should be recommended, as it avoids confusion between `root` and the invoking user.

This is because pain points with `sudo nixos-rebuild switch --flake .` include:

1. It evaluates the flake as `root`, ignoring the invoking user's `~/.config/nix/nix.conf`, eval cache, and `~/.local/share/nix/trusted-settings.json`.

1. It for me triggered repeated `nixConfig` trust prompts — twice in a row with `reexec` [quite possibly related because I actually use [Lix](https://lix.systems); but the principle probably still applies, whatever implementation one uses], even for settings already matching /etc/nix/nix.conf).

1. Might hit Git `detected dubious ownership` on user-owned flake repos and leave root-owned artifacts (like `result` symlink, `flake.lock`, `/root/.cache/nix`).

1. More and perhaps most importantly, evaluates arbitrary Nix expressions as `root` unnecessarily when `--sudo` limits elevation to profile switching and `switch-to-configuration`.

I'll raise a PR suggesting a small improvement to make it print a warning.
