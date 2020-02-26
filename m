From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlp: 1.2.2 -> 1.3.1
Date: Wed, 26 Feb 2020 07:00:33 +0000
Message-ID: <81087.rc384304263@nixpkgs.nixlore.dev>
In-Reply-To: <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
References: <81087@nixpkgs.nixlore.dev> <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81087#discussion_r384304263
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -45,77 +34,37 @@ in
> [...]
> -
> -    environment.systemPackages = [ tlp ];
> -
> -    boot.kernelModules = [ "msr" ];
> -
> +    systemd = {
> +      packages = [ tlp ];
> +      # FIXME: Should this only happen when enableRDW = true?

This would be a good comment
https://github.com/linrunner/TLP/blob/a9ada09e0821f275ce5f93dc80a4d81a7ff62ae4/tlp-stat.in#L319

From reading that code and the changelogs, it wants these services masked/disabled in nixos
