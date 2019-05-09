From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: 0.2.45 -> 0.2.46
Date: Thu, 09 May 2019 23:56:33 +0000
Message-ID: <60945.rc282706919@nixpkgs.nixlore.dev>
In-Reply-To: <60945.patch.985c9dd95c28@nixpkgs.nixlore.dev>
References: <60945@nixpkgs.nixlore.dev> <60945.patch.985c9dd95c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60945#discussion_r282706919
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ffsend/default.nix b/pkgs/tools/misc/ffsend/default.nix
> @@ -54,6 +61,6 @@ buildRustPackage rec {
>      homepage = https://gitlab.com/timvisee/ffsend;
>      license = licenses.gpl3;
>      maintainers = [ maintainers.lilyball ];
> -    platforms = platforms.darwin ++ platforms.linux;
> +    platforms = platforms.darwin ++ platforms.linux ++ [ stdenv.lib.systems.inspect.patterns.isBSD ];

I think we can use
```suggestion
    platforms = platforms.unix;
```
