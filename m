From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 15:17:57 +0000
Message-ID: <82003.rc389378788@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389350041@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389350041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389378788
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

Now that I think about it, it should be just left as a library, despite loosing plug-n-playability, shifting its configuration to the end-user.
If you approve I shall make appropriate changes.
P.S. If that's the case, then should I leave "etc/asound.conf" as an example or not?
