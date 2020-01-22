From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Wed, 22 Jan 2020 22:18:29 +0000
Message-ID: <78189.rc369835696@nixpkgs.nixlore.dev>
In-Reply-To: <78189.rc369551076@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev> <78189.rc369551076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#discussion_r369835696
X-GitHub-Login: kraem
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

Sorry didn't see your last reply. I did figure the `rev = "v${version}"` out after some thinking :)
Thanks for the tip on with `nix-prefetch-url -A` instead of `nix-prefetch-url <URL>`
