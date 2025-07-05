From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:44:24 +0000
Message-ID: <371092.rc2187026830@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187026830
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250705094424.jhATn2BtRIt4Hp2FxChEoUhnZl4xqSxVxrNA4RMk5PM@z>

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  postInstall = ''
> +    # This mlibc-gcc uses a specs file to wrap the host's one. It's a hack,
> +    # we don't use it.
> +    rm $out/bin/mlibc-gcc $out/lib/mlibc-gcc.specs
> +
> +    # some mlibc headers depend on linux headers
> +    # scsi/* is provided by mlibc
> +    ln -s $(ls -d ${linuxHeaders}/include/* | grep -v "scsi$") $dev/include

`find` would be nicer than parsing ls output.
