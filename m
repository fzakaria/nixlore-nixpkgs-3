From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Wed, 05 Aug 2020 05:04:37 +0000
Message-ID: <79068.rc465474706@nixpkgs.nixlore.dev>
In-Reply-To: <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev> <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#discussion_r465474706
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    longDescription = ''
> +      VVVVVV is a platform game all about exploring one simple mechanical
> +      idea - what if you reversed gravity instead of jumping?
> +    '';
> +    homepage = "https://thelettervsixtim.es";
> +    license = if fullGame then licenses.unfree else licenses.unfreeRedistributable;
> +    maintainers = [ maintainers.dkudriavtsev ];
> +    platforms = [ platforms.linux platforms.darwin ];

this makes `[[string]]` we want `[string]`
```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
