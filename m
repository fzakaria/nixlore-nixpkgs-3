From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Sun, 29 Dec 2019 18:17:44 +0000
Message-ID: <63853.rc361864952@nixpkgs.nixlore.dev>
In-Reply-To: <63853.patch.8b976dbdb1d4@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.patch.8b976dbdb1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r361864952
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/galario/default.nix b/pkgs/development/libraries/galario/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    cp -r ${great-cmake-cookoff} build/external/src/GreatCMakeCookOff
> +    chmod -R 777 build/external/src/GreatCMakeCookOff
> +  '';
> +
> +  preCheck = ''
> +    ${if stdenv.isDarwin then "export DYLD_LIBRARY_PATH=$(pwd)/src/" else "export LD_LIBRARY_PATH=$(pwd)/src/"}
> +    ${if enablePython then "sed -i -e 's|^#!.*|#!${stdenv.shell}|' python/py.test.sh" else ""}
> +  '';

We usually don't use interpolation to add two strings.
```nix
  preCheck = ''
    export ${stdenv.optionalString stdenv.isDarwin "DY"}LD_LIBRARY_PATH=$(pwd)/src/
  '' + (stdenv.optionalString enablePython ''
    sed -i -e 's|^#!.*|#!${stdenv.shell}|' python/py.test.sh
  '');
```
