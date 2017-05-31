From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 21:29:33 +0000
Message-ID: <26287.rc119478699@nixpkgs.nixlore.dev>
In-Reply-To: <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119478699
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-libs.nix b/nixos/modules/config/system-libs.nix
> @@ -0,0 +1,114 @@
> [...]
> +          rm "$i"
> +        fi
> +      done
> +    '';
> +  };
> +
> +  libPath = mkLibPath pkgs;
> +  libPath32 = mkLibPath pkgs.pkgsi686Linux;

Having both implies that installing lib32 support would cause the system to compile an x86 toolchain in addition to the existing x86_64 toolchain.  This sounds like way too much overhead to me. Couldn't such package already provide a lib32 directory as part of the outputs of the package?
