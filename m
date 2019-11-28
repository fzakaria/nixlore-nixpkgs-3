From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:44:51 +0000
Message-ID: <74242.rc351931559@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.5b8e515add8e@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.5b8e515add8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351931559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  patches = [ ./0001-patch-datadir.patch ];
> +
> +  preInstallPhases = "exportDestdir";
> +
> +  exportDestdir = "export DESTDIR=$out";
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ];

Could you add a comment with link to upstream issue as per https://github.com/NixOS/nixpkgs/issues/36468
