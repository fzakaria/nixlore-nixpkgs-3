From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Sun, 08 Dec 2019 00:45:21 +0000
Message-ID: <74999.rc355152278@nixpkgs.nixlore.dev>
In-Reply-To: <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r355152278
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spim/default.nix b/pkgs/applications/virtualization/spim/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  installPhase = ''
> +    install -sDm0755 QtSpim $out/bin/qtspim
> +
> +    install -D ../Documentation/qtspim.man $out/usr/share/man/man1/qtspim.1
> +    gzip -f --best $out/usr/share/man/man1/qtspim.1
> +
> +    install -d $out/usr/share/qtspim

All of these paths should be `$out/share/...` (no `/usr` prefix). This may affect finding the files at runtime.
