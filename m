From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-delta: init at 0.33.0
Date: Mon, 28 Dec 2026 17:07:36 +0000
Message-ID: <608373.rc5076593399@nixpkgs.nixlore.dev>
In-Reply-To: <608373.patch.91207e133451@nixpkgs.nixlore.dev>
References: <608373@nixpkgs.nixlore.dev> <608373.patch.91207e133451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608373#discussion_r5076593399
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228170736.b2sguHtO1JsJeLUxbfWNYVqlx6UA_G8tHywOSdT8wGc@z>

> diff --git a/pkgs/by-name/ze/zed-delta/package.nix b/pkgs/by-name/ze/zed-delta/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    cp -a . "$appDir/"
> +    chmod -R u+w "$appDir"
> +
> +    # Nixpkgs' libxkbcommon embeds the matching xkeyboard-config store path;
> +    # the bundled build expects /usr/share/X11/xkb.
> +    rm "$appDir/lib/libxkbcommon.so.0" "$appDir/lib/libxkbcommon-x11.so.0"
> +
> +    # Keep the shipped libc++, libc++abi, and libunwind ahead of Nix libs.

This seems unusual to me. Are you sure this works fine?
