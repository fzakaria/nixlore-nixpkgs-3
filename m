From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 13:56:55 +0000
Message-ID: <82003.rc389371828@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389350041@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389350041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389371828
X-GitHub-Login: ymeister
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

For alsa to work with this plugin it needs to know the location of the library, but unfortunately alsa has no dynamic way to add library paths ($ALSA_PLUGIN_DIR doesn't work #6860), so the only viable solution is to statically write library paths in either "/etc/asound.conf" or "\~/.asoundrc". If it was in "/etc/asound.conf", then, as you stated above, it could have been implemented as a module and "/etc/asound.conf" could point to either "${alsaequal}/lib/alsa-lib/..." or to "/run/current-system/sw/lib/alsa-lib/...", but if the user doesn't want to install this library system-wide, then the only option he has is to use "\~/.asoundrc" and make it point to either "${alsaequal}/lib/alsa-lib/..." or "$HOME/nix-profile/lib/alsa-lib/...".

Taking into consideration that (in my opinion) this library is intended to be mainly used with alsamixer to provide real-time adjustable UI for an equalizer, I wrote this script that by default sets up appropriate "\~/.asoundrc" that points to "${alsaequal}/lib/alsa-lib". But as this file is in user-space and location of "${alsaequal}" is prone to change with updates, it checks if "\~/.asoundrc" points to the right location, and if not, makes appropriate changes. After "\~/.asoundrc" is set, it launches "alsamixer -D equal".
