From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Mon, 26 Nov 2018 09:05:13 +0000
Message-ID: <50911.rc236168060@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r236168060
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libwinpr.so.1.1.0
> +    patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libxfreerdp-client.so.2.0.0
> +    patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}:${stdenv.lib.makeLibraryPath buildInputs} --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/sky
> +    sed -i "s#/usr/bin/sky#$out/bin/sky#g" $out/share/applications/sky.desktop
> +    sed -i "s#/usr/lib/sky#$out/bin/#g" $out/share/applications/sky.desktop
> +  '';
> +
> +  meta = with stdenv.lib;{

```suggestion
  meta = with stdenv.lib; {
```
