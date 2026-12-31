From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped.writeSway: init
Date: Thu, 31 Dec 2026 04:22:19 +0000
Message-ID: <609588.r6570145473@nixpkgs.nixlore.dev>
In-Reply-To: <609588@nixpkgs.nixlore.dev>
References: <609588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609588#pullrequestreview-6570145473
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231042219.Fc5ws81XD6jsh3uWfhZYBXlwXS9Idd7J0xk4joUHRxE@z>

Thank you for the contribution!

However, I do not think this abstraction belongs in Nixpkgs.

tldr, configuration generation is outside the scope of the sway package (and module), and we would like to keep it that way (as is for all other wayland compositors). I'd prefer to not introduce a sway-specific configuration dsl that we would have to maintain. This functionality is better maintained independently.

- No other wayland compositor in nixpkgs provides a similar configuration writer.
- This introduces an additional abstraction that needs to track sway's configuration semantics. Even if upstream changes are infrequent (as is the case with sway), this is unnecessary maintenance overhead.
- I can see this being useful if the `programs.sway` module eventually adds a way to configure sway, but even then we would like to align with freeform module options prescribed by [rfc 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). `writeSway` instead introduces its own limited configuration schema.
- Users can already manage their sway configuration using nixpkgs' `environment.etc`, or provide a custom sway package/wrapper. *How* exactly users generate this configuration is outside the scope of nixpkgs, as is the case with other wayland compositors.
- This functionality could be maintained independently and consumed by users who prefer a structured Nix abstraction for generating sway configurations (eg, like the home-manager sway module or the popular [niri-flake](https://github.com/sodiboo/niri-flake) which provides Nix configuration, outside nixpkgs).

Cheers


ps: use wiki.nixos.org for your wiki needs! nixos.wiki is not the official wiki
