From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2018 -> 2020
Date: Sat, 30 May 2020 18:37:39 +0000
Message-ID: <87224.rc432877232@nixpkgs.nixlore.dev>
In-Reply-To: <87224.patch.877af721616e@nixpkgs.nixlore.dev>
References: <87224@nixpkgs.nixlore.dev> <87224.patch.877af721616e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87224#discussion_r432877232
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -66,17 +66,17 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> -    homepage = "http://isabelle.in.tum.de/";
> -    license = "LGPL";
> -    maintainers = [ stdenv.lib.maintainers.jwiegley ];
> -    platforms = stdenv.lib.platforms.linux;
> +    homepage = "https://isabelle.in.tum.de/";
> +    license = licenses.bsd3;
> +    maintainers = [ lib.maintainers.jwiegley ];

```suggestion
    maintainers = [ maintainers.jwiegley ];
```
Build fails, there's a stray `lib` here
