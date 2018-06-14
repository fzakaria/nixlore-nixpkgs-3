From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gildas: init at 201806_a
Date: Thu, 14 Jun 2018 04:02:57 +0000
Message-ID: <41929.rc195297321@nixpkgs.nixlore.dev>
In-Reply-To: <41929.patch.7b01e2b7d682@nixpkgs.nixlore.dev>
References: <41929@nixpkgs.nixlore.dev> <41929.patch.7b01e2b7d682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41929#discussion_r195297321
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  buildPhase=''
> +    make depend
> +    make install
> +  '';
> +
> +  installPhase=''

Can this be moved to the `postInstallPhase`? Then it looks like the standard `installPhase` can call `make install`, which is currently in the `buildPhase`.
