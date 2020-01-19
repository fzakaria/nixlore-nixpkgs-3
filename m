From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Sun, 19 Jan 2020 01:27:50 +0000
Message-ID: <77979.rc368258548@nixpkgs.nixlore.dev>
In-Reply-To: <77979.rc368258525@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.rc368258525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368258548
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0sskq0rssxvna937md446x1489hkhxys1zq03hvl8asjqa259w2q";
> +  };
> +
> +  patches = [ ./0001-patch-datadir.patch ./0002-patch-remove-update-mime-db-script.patch ];
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468

I suppose. I've just copied it from the other packages.

How does one do that? Just mesonFlags = [ "-I... ?
