From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add package for pkgdiff
Date: Thu, 31 Oct 2019 09:34:41 +0000
Message-ID: <72312.rc341034483@nixpkgs.nixlore.dev>
In-Reply-To: <72312.patch.9578a0fe2692@nixpkgs.nixlore.dev>
References: <72312@nixpkgs.nixlore.dev> <72312.patch.9578a0fe2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72312#discussion_r341034483
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pkgdiff/default.nix b/pkgs/tools/misc/pkgdiff/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool for visualizing changes in Linux software packages";
> +    homepage = https://lvc.github.io/pkgdiff/;
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ sweber ];
> +    platforms = platforms.linux ++ platforms.darwin;

I think this can be even more generalized (according to the website):

```suggestion
    platforms = platforms.unix;
```
