From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Mon, 19 Aug 2019 18:41:09 +0000
Message-ID: <65247.rc315355650@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.5d07172f2fef@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.5d07172f2fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r315355650
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/12.nix b/pkgs/development/compilers/openjdk/openjfx/12.nix
> @@ -87,24 +88,20 @@ in makePackage {
> [...]
>    meta = with stdenv.lib; {
>      homepage = http://openjdk.java.net/projects/openjfx/;
> -    license = openjdk.meta.license;
> +    license = openjdk12.meta.license;
>      description = "The next-generation Java client toolkit.";
>      maintainers = with maintainers; [ abbradar ];
> -    platforms = openjdk.meta.platforms;
> +    platforms = [ "i686-linux" "x86_64-linux" ];

This could be a little bit smarter if you took ```lib.attrNames outputHashes```. It should still work for platforms, we just don't have hashes added for them.
