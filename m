From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Sat, 17 Aug 2019 07:37:56 +0000
Message-ID: <65247.rc314938510@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.4aaaf515dcf3@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.4aaaf515dcf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r314938510
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -87,24 +88,20 @@ in makePackage {
> [...]
>      # Remove references to bootstrap.
>      find "$out" -name \*.so | while read lib; do
> -      new_refs="$(patchelf --print-rpath "$lib" | sed -E 's,:?${bootjdk}[^:]*,,')"
> +      new_refs="$(patchelf --print-rpath "$lib" | sed -E 's,:?${openjdk11-bootstrap}[^:]*,,')"
>        patchelf --set-rpath "$new_refs" "$lib"
>      done
> -
> -    # Test to make sure that we don't depend on the bootstrap

I remember faintly that for some reason `disallowedReferences` didn't work for me when I wrote this. Then again, I don't see _why_ should they fail and I failed to properly document the reason. If it builds it should work so let's keep it that way.
