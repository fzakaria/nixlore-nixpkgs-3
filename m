From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libnacl: init at 1.5.0
Date: Sun, 19 Mar 2017 19:14:07 +0000
Message-ID: <24020.rc106815546@nixpkgs.nixlore.dev>
In-Reply-To: <24020.rc106813818@nixpkgs.nixlore.dev>
References: <24020@nixpkgs.nixlore.dev> <24020.rc106813818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24020#discussion_r106815546
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libnacl/default.nix b/pkgs/development/python-modules/libnacl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    substituteInPlace "./libnacl/__init__.py" --replace "ctypes.cdll.LoadLibrary('libsodium.so')" "ctypes.cdll.LoadLibrary('${pkgs.libsodium}/lib/libsodium.so')"
> +  '';
> +
> +  meta = {
> +    description = "Python bindings for libsodium based on ctypes";
> +    homepage = "https://pypi.python.org/pypi/libnacl";
> +    license = stdenv.lib.licenses.asl20;
> +    platforms = stdenv.lib.platforms.unix;

Ok, done.
