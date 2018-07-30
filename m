From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Mon, 30 Jul 2018 05:18:18 +0000
Message-ID: <44148.rc206016773@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc205969950@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc205969950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r206016773
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    chmod +x bin/{apdutool,capdump,capgen,converter,cref,exp2text,jcwde,scriptgen,verifycap,verifyexp,verifyrev}
> +    chmod u+w bin/cref
> +    patchelf --set-interpreter "$(cat "$NIX_CC/nix-support/dynamic-linker")" bin/cref
> +
> +    mkdir "$out"
> +    cp -R bin "$out"
> +    cp -R lib "$out"

The SDK appears to expect to find the `.jar` in `../lib/*.jar` from the `bin/` directory, so, with a choice between either patching all the scripts (and likely mis-patching `cref`) I guess it's easier to just put it there? :)
