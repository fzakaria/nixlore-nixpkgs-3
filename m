From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-awk: init at 0-unstable-2026-12-28
Date: Wed, 21 Oct 2026 02:01:14 +0000
Message-ID: <575781.rc4332272489@nixpkgs.nixlore.dev>
In-Reply-To: <575781.rc4310182973@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev> <575781.rc4310182973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781#discussion_r4332272489
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021020114.8r_uhrAfb5jwAr1bu2bjfVTSh9j5_ucmRD6pVGFFxM0@z>

> diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  buildInputs = [
> +    libclang.lib
> +  ];
> +
> +  # Checks fail to compile :(
> +  doCheck = false;

It was a compilation error, the tests didn't even start to run. Luckily they only fail if I try to compile in release mode. This also happens outside nix. I will report it unless it is already an issue upstream. Latest push checks in debug mode.
