From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 16 Jul 2019 21:09:04 +0000
Message-ID: <64931.rc304120405@nixpkgs.nixlore.dev>
In-Reply-To: <64931.rc304093141@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev> <64931.rc304093141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#discussion_r304120405
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -1,103 +1,130 @@
> [...]
> +    buildInputs = [ cpio ];
>  
> -    # Patch wire-desktop
> -    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -      --set-rpath "${rpath}:$out/opt/Wire" \
> -      "$out/opt/Wire/wire-desktop"
> +    unpackPhase = ''
> +      /usr/bin/xar -xf $src

I'll delve into this more tomorrow. But when I drop the `/usr/bin` (and add xar as an argument and buildInput) nix-build seems to hang after the download. No idea what's going on there.
