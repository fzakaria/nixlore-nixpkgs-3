From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Sun, 29 Jul 2018 11:27:02 +0000
Message-ID: <44148.rc205969943@nixpkgs.nixlore.dev>
In-Reply-To: <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r205969943
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    chmod +x bin/{apdutool,capdump,capgen,converter,cref,exp2text,jcwde,scriptgen,verifycap,verifyexp,verifyrev}
> +    chmod u+w bin/cref
> +    patchelf --set-interpreter "$(cat "$NIX_CC/nix-support/dynamic-linker")" bin/cref
> +
> +    mkdir "$out"
> +    cp -R bin "$out"
> +    cp -R lib "$out"
> +    cp -R api_export_files "$out"

I'd suggest to put this in `$out/share/javacard-devkit` instead of directly in `$out`.
