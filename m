From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Mon, 07 Nov 2016 14:47:27 +0000
Message-ID: <16540.rc86789013@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86789013
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
> @@ -0,0 +1,109 @@
> [...]
> +    ln -s ${binutils}/bin/lipo
> +  '';
> +}
> +
> +# other commands in /bin/
> +#   asa
> +#   cmpdylib (in cctools)
> +#   ctags (in developer_cmds)

We should have an Nixified ctags elsewhere in nixpkgs, right? I wouldn't bother pulling in all of developer_cmds for ctags when it's just a fork of the real one.
