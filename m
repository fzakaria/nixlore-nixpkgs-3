From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: do not replace path to zoneinfo.zip and mime.types
Date: Sun, 08 Dec 2019 19:23:18 +0000
Message-ID: <75013.rc355208482@nixpkgs.nixlore.dev>
In-Reply-To: <75013.patch.051bc353d06c@nixpkgs.nixlore.dev>
References: <75013@nixpkgs.nixlore.dev> <75013.patch.051bc353d06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75013#discussion_r355208482
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
> @@ -97,7 +97,10 @@ stdenv.mkDerivation rec {
>      rm src/net/cgo_unix_test.go
>  
>    '' + optionalString stdenv.isLinux ''
> -    sed -i 's,/usr/share/zoneinfo/,${tzdata}/share/zoneinfo/,' src/time/zoneinfo_unix.go
> +    # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
> +    # that run outside a nix server
> +    sed -i 's,\"/usr/share/zoneinfo/,"${tzdata}/share/zoneinfo/\"\,\n\t&,' src/time/zoneinfo_unix.go

I wonder why are using the zoneinfo from Nix on Linux only. Is there something I'm not aware of @LnL7?
