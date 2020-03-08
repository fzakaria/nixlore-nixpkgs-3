From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 14:35:10 +0000
Message-ID: <82003.rc389374955@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389350041@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389350041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389374955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/default.nix b/pkgs/tools/audio/alsaequal/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      type plug;
> +      slave.pcm plugequal;
> +    }
> +    EOF
> +
> +    mkdir -p "$out/bin"
> +    cat << EOF >> "$out/bin/alsaequal"
> +    #!/bin/sh

OK you've somewhat convinced me this package should include in a `$out/etc/asound.conf`. But I'm not sure I see the need for the script. If a user installs this package to their user environment, thry'll be able to find this package's `asound.conf` in `~/.nix-profile/etc` and the library in `~/.nix-profile/lib/alsa-lib`. He can manage his `~/.asoundrc` on his own and point to the library to `~/.nix-profile/lib/alsa-lib` and not `${alsaequal}/lib/alsa-lib`.

Considering this, I think it would be better to introduce changes to https://github.com/NixOS/nixpkgs/blob/0ba1c9f4aff52a49a89fa90888fbefe9aac9bc09/nixos/modules/services/audio/alsa.nix instead.

BTW according to my findings, there is no `include` mechanism in alsa's configuration system but it seems someone has overcome that via Nixpkgs's wrapping:

https://github.com/NixOS/nixpkgs/blob/0ba1c9f4aff52a49a89fa90888fbefe9aac9bc09/pkgs/top-level/all-packages.nix#L16132-L16134

I couldn't find usages of `alsaPluginsWrapper` in Nixpkgs, but I'm positive it was not made in vain.
