From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 16 Jul 2019 19:59:35 +0000
Message-ID: <64931.rc304093141@nixpkgs.nixlore.dev>
In-Reply-To: <64931.patch.4665e883b26b@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev> <64931.patch.4665e883b26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#discussion_r304093141
X-GitHub-Login: worldofpeace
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

Why is this an absolute path?
