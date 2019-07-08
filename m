From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: init at 10.8.0
Date: Mon, 08 Jul 2019 13:52:47 +0000
Message-ID: <64109.rc301104551@nixpkgs.nixlore.dev>
In-Reply-To: <64109.rc301079394@nixpkgs.nixlore.dev>
References: <64109@nixpkgs.nixlore.dev> <64109.rc301079394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64109#discussion_r301104551
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +    # XDG desktop item
> +    cp -r usr/share/applications $out/share/applications
> +
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +             --set-rpath ${rpath}:$out/libexec/draw.io $out/libexec/draw.io/draw.io
> +
> +    wrapProgram $out/libexec/draw.io/draw.io \

Done, I have also added `systemd` to the path here (since the library path wasn't isn't added through `patchelf` anymore).
