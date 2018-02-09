From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freeplane: init at 1.6.13
Date: Fri, 09 Feb 2018 10:45:55 +0000
Message-ID: <34752.rc167195319@nixpkgs.nixlore.dev>
In-Reply-To: <34752.rc167161051@nixpkgs.nixlore.dev>
References: <34752@nixpkgs.nixlore.dev> <34752.rc167161051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34752#discussion_r167195319
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,nix-support}
> +    cp -r BIN $out/nix-support
> +    sed -i 's/which/type -p/' $out/nix-support/BIN/freeplane.sh
> +
> +    cat >$out/bin/freeplane <<EOF

@puffnfresh explained to me how it works. I'll update as soon as Freeplane .desktop PR is done.
