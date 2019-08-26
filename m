From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Mon, 26 Aug 2019 00:55:59 +0000
Message-ID: <66600.rc317423629@nixpkgs.nixlore.dev>
In-Reply-To: <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r317423629
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  buildInputs = [ lzma lzo wget zlib ];
> +
> +  patches = [ patch ];
> +  patchFlags = [ "-p0" ];
> +
> +  postPatch = ''

You can likely replace this `postPatch` with `sourceRoot = "squashfs4.3/squashfs-tools` or something along those lines.
