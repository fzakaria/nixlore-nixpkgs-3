From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 31 Jul 2018 00:26:25 +0000
Message-ID: <44148.rc206362964@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc205969979@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc205969979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r206362964
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    unzip $src
> +
> +    cd "java_card_kit-${underscoreVersion}"
> +    unzip "java_card_kit-${underscoreVersion}-rr-bin-linux-do.zip"
> +
> +    chmod +x bin/{apdutool,capdump,capgen,converter,cref,exp2text,jcwde,scriptgen,verifycap,verifyexp,verifyrev}
> +    chmod u+w bin/cref
> +    patchelf --set-interpreter "$(cat "$NIX_CC/nix-support/dynamic-linker")" bin/cref

After discussion over IRC, I was just being stupid and assuming that `nix-shell --pure -p pkgsi686Linux.glibc` actually was pure, while it actually gave the 64-bits `ldd` (due to the internals of `-p`).

So with the actual `ldd`, that does perform recursive resolution of the runpath, the problem is solved and both `libc.so.6` and `libnsl.so.1` are already provided by the runpath. So no longer any problem here :)
