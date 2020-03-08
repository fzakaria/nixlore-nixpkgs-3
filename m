From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 14:37:11 +0000
Message-ID: <82003.rc389375143@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389350041@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389350041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389375143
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

@MarcWeber wrote `alsaPluginsWrapper` in 2009, according to git blame :) Maybe he would be able to explain the original motive behind it.
