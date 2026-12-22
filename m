From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: remove libgcrypt by replacing libssh2 with the nixpkgs version
Date: Tue, 22 Dec 2026 13:00:43 +0000
Message-ID: <604655.rc5017495257@nixpkgs.nixlore.dev>
In-Reply-To: <604655.patch.ef817943757a@nixpkgs.nixlore.dev>
References: <604655@nixpkgs.nixlore.dev> <604655.patch.ef817943757a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604655#discussion_r5017495257
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222130043.OvEHdVrU0eKfFqmvzkd-j-iB0f5FHN8pmk8u3L5AoGA@z>

> diff --git a/pkgs/by-name/qq/qq/linux.nix b/pkgs/by-name/qq/qq/linux.nix
> @@ -98,6 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
>      rm -r $out/opt/QQ/resources/app/libssh2.so.1
> +    rm -f $out/opt/QQ/resources/app/avsdk/bugly/libssh2.so.1
> +
> +    ln -s ${libssh2}/lib/libssh2.so.1 \
> +      $out/opt/QQ/resources/app/avsdk/bugly/libssh2.so.1

This could just be force linked:
```suggestion
    ln -sf ${libssh2}/lib/libssh2.so.1 \
      $out/opt/QQ/resources/app/avsdk/bugly/libssh2.so.1
```
