From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 09:08:08 +0000
Message-ID: <82003.rc389350041@nixpkgs.nixlore.dev>
In-Reply-To: <82003.patch.a0c9e953c7e0@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.patch.a0c9e953c7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389350041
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

This executable is not part of upstream's intention, for as far as I can tell after reading their README and `Makefile`. It seems they intended this to be a library that alsa will load if the alsa's configuration file tells it to. Could you please explain what's the purpose of this script and what it does?
