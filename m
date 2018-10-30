From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Tue, 30 Oct 2018 20:16:59 +0000
Message-ID: <47059.rc229469404@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r229469404
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix b/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # configure: error: could not find Python lib
> +  configurePhase = ''
> +    NOCONFIGURE=1 ./autogen.sh
> +
> +    substituteInPlace ./configure \
> +        --replace /usr/bin/file "${file}/bin/file"
> +
> +    ./configure --prefix=$out --sysconfdir=/etc --localstatedir=/var \

You can use `configureFlags` if you do not override the `configurePhase`
