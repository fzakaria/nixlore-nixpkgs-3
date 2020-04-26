From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.cinnamon-screensaver: init at 4.4.0
Date: Sun, 26 Apr 2020 18:33:02 +0000
Message-ID: <86069.rc415371523@nixpkgs.nixlore.dev>
In-Reply-To: <86069.rc415371408@nixpkgs.nixlore.dev>
References: <86069@nixpkgs.nixlore.dev> <86069.rc415371408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86069#discussion_r415371523
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    NOCONFIGURE=1 bash ./autogen.sh
> +  '';
> +
> +  postFixup = ''
> +    for f in $out/bin/*; do
> +      wrapProgram "$f" "--prefix" "GI_TYPELIB_PATH" ":" "$out/lib/girepository-1.0"
> +    done
> +  '';

it doesn't recognize the typelib in $out
