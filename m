From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Fri, 24 Feb 2017 02:45:25 +0000
Message-ID: <23122.rc102869596@nixpkgs.nixlore.dev>
In-Reply-To: <23122.patch.d753ba4b22f5@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev> <23122.patch.d753ba4b22f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#discussion_r102869596
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.8.nix b/pkgs/development/compilers/go/1.8.nix
> @@ -0,0 +1,164 @@
> [...]
> +           else if stdenv.isArm then "arm"
> +           else throw "Unsupported system";
> +  GOARM = optionalString (stdenv.system == "armv5tel-linux") "5";
> +  GO386 = 387; # from Arch: don't assume sse2 on i686
> +  CGO_ENABLED = 1;
> +  GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
> +
> +  # The go build actually checks for CC=*/clang and does something different, so we don't

❤️ seeing comments like this
