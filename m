From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: init at 5.0
Date: Sat, 01 Jul 2017 10:01:52 +0000
Message-ID: <25235.rc125159717@nixpkgs.nixlore.dev>
In-Reply-To: <25235.patch.bdc99c82f088@nixpkgs.nixlore.dev>
References: <25235@nixpkgs.nixlore.dev> <25235.patch.bdc99c82f088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25235#discussion_r125159717
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic-cmake.nix b/pkgs/development/compilers/mono/generic-cmake.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ++ stdenv.lib.optionals withLLVM [
> +    "--enable-llvm"
> +    "--enable-llvmloaded"
> +    "--with-llvm=${llvm}"
> +  ];
> +
> +  configurePhase = ''
> +    substituteInPlace ./autogen.sh --replace "/usr/bin/env sh" "/bin/sh"

See https://github.com/NixOS/nixpkgs/issues/183
