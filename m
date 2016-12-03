From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 07:47:28 +0000
Message-ID: <20859.rc90752759@nixpkgs.nixlore.dev>
In-Reply-To: <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev> <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#discussion_r90752759
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sed -i -e '/^CFLAGS =/ s/$/ -w/' src/Makefile
> +  '';
> +
> +  installPhase = ''
> +    make install
> +    echo $out
> +    find $out
> +    wrapProgram $out/bin/gopenvpn --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects}

Please move `wrapProgram` to `postInstall` and skip all commands above.
