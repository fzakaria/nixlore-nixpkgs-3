From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 13:03:38 +0000
Message-ID: <45703.rc213303832@nixpkgs.nixlore.dev>
In-Reply-To: <45703.patch.a3f8a2c56f8e@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev> <45703.patch.a3f8a2c56f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#discussion_r213303832
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig texinfo ];
>    buildInputs = [ libuuid gettext ];
>  
> +  # Only use glibc's __GNUC_PREREQ(X,Y) (checks if compiler is gcc version >= X.Y) when using glibc
> +  # It's safe to use on non-gcc is glibc's features.h is being used.

It is not clear to me what you mean with:

```
# It's safe to use on non-gcc is glibc's features.h is being used. 
```
