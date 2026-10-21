From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-awk: init at 0-unstable-2026-12-28
Date: Wed, 21 Oct 2026 02:03:40 +0000
Message-ID: <575781.rc4332284421@nixpkgs.nixlore.dev>
In-Reply-To: <575781.rc4310188527@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev> <575781.rc4310188527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781#discussion_r4332284421
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021020340.drmuA3QZBDC780FhtCHdoAErjh0nxKzzR4I0-t9-iLc@z>

> diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  buildInputs = [
> +    libclang.lib
> +  ];
> +

The version is reported as 0.1.0, which I assume will be the case until we actually hit 0.1.0. Until then we will periodically update onto master. As such, `versionCheckHook` will not work. :(
