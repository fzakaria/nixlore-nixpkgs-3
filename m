From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.2.3 -> 7.0.0
Date: Mon, 06 Apr 2020 17:26:36 +0000
Message-ID: <84454.rc404263377@nixpkgs.nixlore.dev>
In-Reply-To: <84454.patch.47468ae931a4@nixpkgs.nixlore.dev>
References: <84454@nixpkgs.nixlore.dev> <84454.patch.47468ae931a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84454#discussion_r404263377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -27,20 +27,30 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    cp -r * $pslibs
> +
> +	  rm $pslibs/libcrypto.so.1.0.0
> +	  rm $pslibs/libssl.so.1.0.0
> +
> +	  patchelf --replace-needed libcrypto.so.1.0.0 libcrypto.so.1.1 $pslibs/libmi.so
> +	  patchelf --replace-needed libssl.so.1.0.0 libssl.so.1.1 $pslibs/libmi.so

do you mind making this darwin compatible?

```
rm: cannot remove '/nix/store/kca66mmwd5sakpa836hmcdz1dqj260ms-powershell-7.0.0/share/powershell/libcrypto.so.1.0.0': No such file or directory
builder for '/nix/store/a3yv0rvwf11jms0i3h5466ph7kmcwfwg-powershell-7.0.0.drv' failed with exit code 1
error: build of '/nix/store/a3yv0rvwf11jms0i3h5466ph7kmcwfwg-powershell-7.0.0.drv' failed
```
