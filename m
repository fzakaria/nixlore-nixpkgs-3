From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-import-id: init at 5.8
Date: Wed, 26 Feb 2020 12:05:40 +0000
Message-ID: <81028.rc384450878@nixpkgs.nixlore.dev>
In-Reply-To: <81028.patch.5214b7244c72@nixpkgs.nixlore.dev>
References: <81028@nixpkgs.nixlore.dev> <81028.patch.5214b7244c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81028#discussion_r384450878
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ssh-import-id/default.nix b/pkgs/tools/admin/ssh-import-id/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  # handlers require main bin, main bin requires handlers
> +  makeWrapperArgs = [ "--prefix" ":" "$out/bin:${stdenv.lib.makeBinPath extraHandlers}" ];

I actually realized you don't need that at all, wrap.sh adds all inputs to PATH in the wrapper https://github.com/NixOS/nixpkgs/blob/bee470ef9a8dc8af085e89135be94875552198f7/pkgs/development/interpreters/python/wrap.sh#L101. You can confirm this by looking at any python apps wrapper.

What you can instead do is just add `extraHandlers` to `propagatedBuildInputs`
