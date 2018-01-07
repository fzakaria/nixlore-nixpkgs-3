From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: wrap to prevent installing all the files in profile
Date: Sun, 07 Jan 2018 00:23:25 +0000
Message-ID: <33330.rc160037984@nixpkgs.nixlore.dev>
In-Reply-To: <33330.patch.6c6f620e5908@nixpkgs.nixlore.dev>
References: <33330@nixpkgs.nixlore.dev> <33330.patch.6c6f620e5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33330#discussion_r160037984
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -1,46 +1,28 @@
> [...]
> -       and try to boil down Scala’s types into a smaller set of more fundamental constructs.
> -       The theory behind these constructs is researched in DOT, a calculus for dependent object types.
> -    '';
> -    homepage = http://dotty.epfl.ch/;
> -    license = licenses.bsd3;
> -    platforms = platforms.all;
> -    maintainers = [maintainers.karolchmist];
> +  meta = with dotty-bare.meta; {

```
  inherit (dotty-bare) meta;
```
