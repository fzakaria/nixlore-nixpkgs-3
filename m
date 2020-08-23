From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copper: init at 4.4
Date: Sun, 23 Aug 2020 16:48:19 +0000
Message-ID: <88545.rc475240453@nixpkgs.nixlore.dev>
In-Reply-To: <88545.rc475207886@nixpkgs.nixlore.dev>
References: <88545@nixpkgs.nixlore.dev> <88545.rc475207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88545#discussion_r475240453
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/copper/default.nix b/pkgs/development/compilers/copper/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +#  make BACKEND=llvm COPPER=stage3/copper-elf64 copper-llvm
> +#  make BACKEND=c COPPER=stage3/copper-elf64 copper-c
> +  '';
> +  installPhase = ''
> +  make BACKEND=elf64 install prefix=$out
> +#  make BACKEND=c install prefix=$out
> +#  make BACKEND=llvm install prefix=$out
> +  '';

Done, thanks for the review.
