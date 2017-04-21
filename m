From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbsd: fixup on darwin
Date: Fri, 21 Apr 2017 01:22:34 +0000
Message-ID: <25069.rc112592743@nixpkgs.nixlore.dev>
In-Reply-To: <25069.rc112590606@nixpkgs.nixlore.dev>
References: <25069@nixpkgs.nixlore.dev> <25069.rc112590606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25069#discussion_r112592743
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbsd/default.nix b/pkgs/development/libraries/libbsd/default.nix
> @@ -1,18 +1,33 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace configure.ac \
> +      --replace "m4_esyscmd([./get-version])" "${version}"
> +    sed -i '38i#undef strlcpy' include/bsd/string.h
> +    sed -i '38i#undef strlcat' include/bsd/string.h
> +    substituteInPlace src/setproctitle.c \
> +     --replace 'extern typeof(setproctitle_impl) setproctitle_stub __attribute__((weak, alias("setproctitle_impl")));' ""

ok I just combined everything into one patch. That way we won't change the hash for Linux systems.
