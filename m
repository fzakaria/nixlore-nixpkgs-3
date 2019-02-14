From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 14 Feb 2019 20:53:30 +0000
Message-ID: <55750.rc257007450@nixpkgs.nixlore.dev>
In-Reply-To: <55750.patch.b86e62d30d46@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.patch.b86e62d30d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r257007450
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/bintools.nix b/pkgs/development/compilers/llvm/7/bintools.nix
> @@ -0,0 +1,19 @@
> [...]
> +     ln -s $prog $out/bin/${prefix}$(basename $prog)
> +   done
> +   for prog in ${llvm}/bin/*; do
> +     ln -s $prog $out/bin/${prefix}$(echo $(basename $prog) | sed -e "s|llvm-||")
> +     ln -sf $prog $out/bin/${prefix}$(basename $prog)
> +   done
> +   rm -f $out/bin/${prefix}cat
> +   ln -s ${lld}/bin/lld $out/bin/${prefix}ld

LOL I see my comment re:using llvm bits symlinked over ... is not news to you! :dagger: 

FWIW this might be a great deal simpler and more predictable if instead of shell globs and loops it used `linkFarm` or whichever over in `trivial-builders.nix`.  I think enumerating what we intend/expect to symlink is reasonable- the number shouldn't grow much higher than it is and this way nothing sneaks in as part of a bump :).
