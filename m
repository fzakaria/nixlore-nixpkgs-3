From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 09:16:32 +0000
Message-ID: <27935.rc131518224@nixpkgs.nixlore.dev>
In-Reply-To: <27935.patch.ab083487db08@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev> <27935.patch.ab083487db08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#discussion_r131518224
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/grsecurity-config.nix b/pkgs/os-specific/linux/kernel/grsecurity-config.nix
> @@ -0,0 +1,117 @@
> [...]
> +PAX_MEMORY_STRUCTLEAK y # bzero structs
> +PAX_REFCOUNT y # (re)count references
> +PAX_USERCOPY y # apply bounds copy_{from, to}_user
> +PAX_SIZE_OVERFLOW y # assert size signature on function arguments
> +PAX_SIZE_OVERFLOW_EXTRA n # do extra dynamic analysis
> +PAX_INITIFY y # free unused kernel functions
> +PAX_INITIFY_VERBOSE y # enable verbose mode to aid in debugging
> +PAX_LATENT_ENTROPY y # generate more entropy at boot

Enabling latent entropy instruments various functions to perform entropy gathering at runtime. The utility of doing that on a general-purpose kernel is debatable.
