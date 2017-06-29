From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gambit and gerbil
Date: Thu, 29 Jun 2017 07:17:49 +0000
Message-ID: <26947.rc124727380@nixpkgs.nixlore.dev>
In-Reply-To: <26947.patch.45faf09eb4c4@nixpkgs.nixlore.dev>
References: <26947@nixpkgs.nixlore.dev> <26947.patch.45faf09eb4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26947#discussion_r124727380
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
> @@ -1,31 +1,71 @@
> [...]
> +    chmod -R u+w boot &&
> +    rm -f boot/gsc/*.scm &&
> +    cp -a gsc/*.scm boot/gsc/ &&
> +    (cd boot/gsc && make bootclean ) &&
> +    (cd boot && ./configure && make bootstrap ) &&
> +    cp -a boot/gsc-boot* ./ &&
> +    make -j2 from-scratch &&
> +    make check

I think there is a separate phase for this.
