From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Sat, 08 Jul 2017 19:11:07 +0000
Message-ID: <27194.rc126288208@nixpkgs.nixlore.dev>
In-Reply-To: <27194.patch.e170187df12a@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.patch.e170187df12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r126288208
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
> @@ -0,0 +1,255 @@
> [...]
> +      patchELF $jre
> +      propagatedNativeBuildInputs+=" $jre"
> +
> +      # Propagate the setJavaClassPath setup hook from the JRE so that
> +      # any package that depends on the JRE has $CLASSPATH set up
> +      # properly.
> +      mkdir -p $jre/nix-support
> +      echo -n "${setJavaClassPath}" > $jre/nix-support/propagated-native-build-inputs

echo -n -> printf %s
