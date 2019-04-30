From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: configurable system-wide malloc
Date: Tue, 30 Apr 2019 23:42:37 +0000
Message-ID: <60187.rc279975907@nixpkgs.nixlore.dev>
In-Reply-To: <60187.patch.a84be28270fe@nixpkgs.nixlore.dev>
References: <60187@nixpkgs.nixlore.dev> <60187.patch.a84be28270fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60187#discussion_r279975907
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -0,0 +1,91 @@
> [...]
> +    rec {
> +      preferLocalBuild = true;
> +      allowSubstitutes = false;
> +      origLibPath = providerConf.libPath;
> +      libName = baseNameOf origLibPath;
> +    }
> +    ''
> +    mkdir -p $out/lib

please indent
