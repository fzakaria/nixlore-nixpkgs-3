From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script snippet "nix" failed
Date: Mon, 20 Jan 2020 11:59:36 +0000
Message-ID: <72372.c576243562@nixpkgs.nixlore.dev>
In-Reply-To: <72372@nixpkgs.nixlore.dev>
References: <72372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72372#issuecomment-576243562
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i think it is even worse.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L372-L386

This will stop the previously running `nix-daemon.service` but the activation phase needs it. So i am not 100% sure of what to do here ? I can't restart the daemon because i am not activated yet... no ? Or should we filter the `nix-daemon` out of the stop list and then restart it at the end ? but then we may have a `nix` version that is not the one used by the `nix-daemon`.

Or i missed something
