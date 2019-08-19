From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Mon, 19 Aug 2019 23:19:42 +0000
Message-ID: <65247.rc315451094@nixpkgs.nixlore.dev>
In-Reply-To: <65247.rc315355650@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.rc315355650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r315451094
X-GitHub-Login: lopsided98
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

I'm not sure if things have gotten better in OpenJFX 12, but OpenJFX 11 requires more than just new hashes to build on other platforms. I'm not sure I like this approach anyway because it makes the code less clear for little benefit.
