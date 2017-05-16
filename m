From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: environment.shellAliases are not available in non-login shell
Date: Tue, 16 May 2017 19:35:33 +0000
Message-ID: <25800.c301891798@nixpkgs.nixlore.dev>
In-Reply-To: <25800@nixpkgs.nixlore.dev>
References: <25800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25800#issuecomment-301891798
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently outgoing SSH is blocked from the WiFi on this cruise ship, so I can't push commits with the remotes I have set up, and my sister is nagging me to get off the computer so we can go out. If you need a quick fix on your own machine (I will be back later today, while I still have internet access, to submit the new PR), just change the `set -gx <...>` lines in the NixOS module for fish (<nixpkgs>/nixos/modules/programs/fish.nix) to  `set -g <...>` and your aliases will get sourced every time the shell starts, so changes will be reflected without a reboot or manually unsetting the relevant variable before starting a new shell (`set -e __fish_nixos_interactive_config_sourced`).

(The latter will do the trick if you want a quick fix without any changes to your Nixpkgs tree.)
