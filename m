From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: build on i686-linux
Date: Mon, 01 Jul 2019 21:50:32 +0000
Message-ID: <63199.rc299230749@nixpkgs.nixlore.dev>
In-Reply-To: <63199.rc299227286@nixpkgs.nixlore.dev>
References: <63199@nixpkgs.nixlore.dev> <63199.rc299227286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63199#discussion_r299230749
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -119,6 +119,6 @@ in buildRustPackage rec {
>      homepage = https://github.com/jwilm/alacritty;
>      license = with licenses; [ asl20 ];
>      maintainers = with maintainers; [ mic92 ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];

mmm... I don't understand. `lib.platforms` is different in release-19.03 and master. Why that?
release-19.03
```
    # back-compat aliases
    platforms = systems.forMeta;
```
master
```
    # back-compat aliases
    platforms = systems.doubles;
```
