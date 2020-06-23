From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: init at 4.5.0
Date: Tue, 23 Jun 2020 05:00:08 +0000
Message-ID: <84730.rc443961979@nixpkgs.nixlore.dev>
In-Reply-To: <84730.patch.0ffeccd89fd1@nixpkgs.nixlore.dev>
References: <84730@nixpkgs.nixlore.dev> <84730.patch.0ffeccd89fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84730#discussion_r443961979
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0fc0y40qphn02857fv2dvhwzzsvgixzchx9i6i0x80xfv7z68fbh";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook mlton ];
> +
> +  # Parallel builds fail because of incorrect dependency information
> +  # in the Makefile.
> +  enableParallelBuilding = false;

```suggestion
```

You can remove this to disable parallel building. Only certain build systems (e.g. cmake and meson) enable parallel building by default.
