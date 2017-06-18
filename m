From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 1.9.818.44-1 -> 1.10.867.38-1
Date: Sun, 18 Jun 2017 13:29:53 +0000
Message-ID: <26694.rc122591076@nixpkgs.nixlore.dev>
In-Reply-To: <26694.patch.f6763c80e187@nixpkgs.nixlore.dev>
References: <26694@nixpkgs.nixlore.dev> <26694.patch.f6763c80e187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26694#discussion_r122591076
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -85,6 +74,6 @@ in stdenv.mkDerivation rec {
>      homepage    = "https://vivaldi.com";
>      license     = licenses.unfree;
>      maintainers = with maintainers; [ otwieracz nequissimus ];
> -    platforms   = platforms.linux;
> +    platforms   = with platforms; intersectLists linux x86_64;

Currently both ways describes the same platforms. Using `platforms.linux` and `platforms.x86_64` looks more general to me.

Maybe we should have an attribute in `platforms` for `"x86_64-linux"`.
