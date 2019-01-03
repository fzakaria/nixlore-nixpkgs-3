From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Thu, 03 Jan 2019 20:19:15 +0000
Message-ID: <53123.rc245121267@nixpkgs.nixlore.dev>
In-Reply-To: <53123.patch.d91b496eac0f@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.patch.d91b496eac0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r245121267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
> @@ -0,0 +1,105 @@
> [...]
> +    patchelf --set-interpreter $interpreter \
> +             --set-rpath $out/lib \
> +             $out/bin/pypy*
> +
> +    pushd $out
> +    ls -l .
> +    find {lib,lib_pypy*} -name "*.so" -exec patchelf --replace-needed "libbz2.so.1.0" "libbz2.so.1" {} \;
> +    find {lib,lib_pypy*} -name "*.so" -exec patchelf --set-rpath ${stdenv.lib.makeLibraryPath deps} {} \;

In future `autoPatchelfHook` could make this process easier and less error-prone.
