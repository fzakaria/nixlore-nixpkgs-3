From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom, atom-beta: nicer fix for #42618
Date: Tue, 26 Jun 2018 19:00:13 +0000
Message-ID: <42628.rc198262294@nixpkgs.nixlore.dev>
In-Reply-To: <42628.patch.9b69d5efd117@nixpkgs.nixlore.dev>
References: <42628@nixpkgs.nixlore.dev> <42628.patch.9b69d5efd117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42628#discussion_r198262294
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
> @@ -36,7 +36,7 @@ let
>          --set-rpath "${atomEnv.libPath}" \
>          $share/resources/app/apm/bin/node
>        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        $out/share/atom${lib.optionalString beta "-beta"}/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux
> +        $out/share/${pname}/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux

You should replace `$out/share/${pname}` with `$share`.
