From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 26 Sep 2026 18:56:45 +0000
Message-ID: <371092.rc4112405807@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4112405807
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260926185645.TKyJ-QFatiYV4ChnejOEZCe5Ihm0bMI30cmAgBN6VTs@z>

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meson,
> +  ninja,
> +  pkg-config,
> +  linuxHeaders,
> +  headersOnly ? false,
> +}:
> +let
> +  stdenv = if headersOnly then stdenvNoCC else stdenvNoLibc;

`nix build -f . mlibc` fails because native GNU libstdc++ headers require `__GLIBC_PREREQ`, which is not defined by mlibc. So should either have a mlibc or freestanding C++ toolchain or just mark broken outside the target set.
