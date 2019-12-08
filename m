From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Sun, 08 Dec 2019 16:05:36 +0000
Message-ID: <74999.rc355196658@nixpkgs.nixlore.dev>
In-Reply-To: <74999.rc355152278@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.rc355152278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r355196658
X-GitHub-Login: aske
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

Thanks, fixed!

Finally found what's up with the docs -- doesn't have anything to do with Qt, just a bunch of hardcoded paths in the source code (missed initially them while stracing as qtspim `access`ed them, while I expected other syscalls).
