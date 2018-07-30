From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Mon, 30 Jul 2018 08:44:29 +0000
Message-ID: <44148.rc206054996@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc205969979@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc205969979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r206054996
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

I don't know where that's used either…

Good catch for noticing it needs `libpcsclite.so`! it also appears to need `libnsl.so.1` and `libc.so.6`. However, for some reason I can't understand, adding `glibc` to the `buildInputs` doesn't appear to make `autoPatchelfHook` auto-correct it. I've now tried quite a number of variations of it, so if you have any idea about what's going wrong…

(the fact that `libnsl-1.1.0` appears to package `libnsl.so.2.0.0` and the fact I'm not even sure it is used somewhere are probably just as important reasons for my decision to ragequit this issue after a few hours, though :°)
