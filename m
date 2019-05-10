From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Fri, 10 May 2019 19:45:40 +0000
Message-ID: <61209.rc283019990@nixpkgs.nixlore.dev>
In-Reply-To: <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r283019990
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    install -d $out/lib
> +    cp bin/scopes $out/bin
> +    cp bin/lib* $out/lib
> +    cp -R lib/* $out/lib/
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -change @executable_path/libscopesrt.dylib $out/lib/libscopesrt.dylib $out/bin/scopes
> +  '';
> +  doInstallCheck = false; # Uses ~/.cache

Have you tried setting `HOME` like
```
export HOME=$(mktemp -d)
```
