From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Sat, 08 Jul 2017 19:09:52 +0000
Message-ID: <27194.rc126288182@nixpkgs.nixlore.dev>
In-Reply-To: <27194.patch.e170187df12a@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.patch.e170187df12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r126288182
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
> @@ -0,0 +1,255 @@
> [...]
> +        if [ "$i" = java ]; then continue; fi
> +        if cmp -s $out/lib/openjdk/bin/$i $jre/lib/openjdk/jre/bin/$i; then
> +          ln -sfn $jre/lib/openjdk/jre/bin/$i $out/lib/openjdk/bin/$i
> +        fi
> +      done
> +
> +      # Generate certificates.
> +      pushd $jre/lib/openjdk/jre/lib/security

I prefer to see subshell instead of a bashism.
