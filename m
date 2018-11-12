From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Mon, 12 Nov 2018 02:28:10 +0000
Message-ID: <48120.rc232521383@nixpkgs.nixlore.dev>
In-Reply-To: <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev> <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120#discussion_r232521383
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out/share/man/man1
> +    cp ${src}/rmount.man $out/share/man/man1/rmount.1
> +    cp ${src}/rmount.bash $out/bin/rmount-noenv
> +    cp ${src}/config.json $out/share/config.json
> +    chmod +x $out/bin/rmount-noenv
> +
> +    makeWrapper $out/bin/rmount-noenv $out/bin/rmount \
> +    --prefix PATH : ${lib.makeBinPath [ nmap jq cifs-utils sshfs ]}

[From `makeWrapper`'s documentation](https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions):

> `wrapProgram` is a convenience function you probably want to use most of the time.

In this particular instance, unless it is expected for a end-user to use `rmount-noenv`, you probably would prefer to use `wrapProgram`.

> `wrapProgram` *`executable`* *`makeWrapperArgs`*
> Convenience function for makeWrapper that automatically creates a sane wrapper file It takes all the same arguments as `makeWrapper`, except for `--argv0`.
