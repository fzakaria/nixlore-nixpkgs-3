From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Wed, 22 Jan 2020 21:43:00 +0000
Message-ID: <78189.rc369819649@nixpkgs.nixlore.dev>
In-Reply-To: <78189.rc369551076@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev> <78189.rc369551076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#discussion_r369819649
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

Ok so I've figured out that tools like `automake`, `autoconf` and other utilities like `which` (which is needed by `get-version.sh`, no pun intended ;) ) are not readily available when using fetchFromGitHub instead of fetchurl so the configure phase does not succeed.

Is there any easy fix to this?
