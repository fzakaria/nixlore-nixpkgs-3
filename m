From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Wed, 22 Jan 2020 21:27:04 +0000
Message-ID: <78189.rc369812473@nixpkgs.nixlore.dev>
In-Reply-To: <78189.rc369551076@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev> <78189.rc369551076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#discussion_r369812473
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rar2fs/default.nix b/pkgs/tools/filesystems/rar2fs/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [ fuse ];
> +
> +  configureFlags = [
> +    "--with-unrar=/build/unrar/"
> +    "--with-unrar-lib=/build/unrar/"
> +  ];
> +
> +  src = fetchurl {

Strange, this should normally work. For special-cases there is `sourceRoot` (https://nixos.org/nixpkgs/manual/#ssec-unpack-phase) but that shouldn't be required in this case (from a quick look at the GH repo).

Btw: You should use `rev = "v${version}` instead of the commit hash ;)

Also, it could be that `0fmdqrs5yvn89ngc26vj5ggnalpwrdm8pdcfszw1wflh78hvd8kb` is a wrong or old hash (you can use `nix-prefetch-url -A rar2fs.src` to get the correct one).

If it doesn't work feel free to push the current version, then I can have a look what's going on.
