From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderizer: init at 2.0.5
Date: Wed, 22 Jan 2020 22:50:37 +0000
Message-ID: <78326.rc369848907@nixpkgs.nixlore.dev>
In-Reply-To: <78326.patch.3baf136be714@nixpkgs.nixlore.dev>
References: <78326@nixpkgs.nixlore.dev> <78326.patch.3baf136be714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78326#discussion_r369848907
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/renderizer/default.nix b/pkgs/development/tools/renderizer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  modSha256 = "1sxg9skd5hjpg2f4wyxh5hwjrplw3b3v32gn61a9yixfk3wvi05x";
> +
> +  meta = with stdenv.lib; {
> +    description = "CLI to render Go template text files";
> +    inherit (src.meta) homepage;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ yurrriq ];
> +    platforms = platforms.unix;

```suggestion
```

Renderer is a pure Go, so it should work everywhere. The platforms default to [Go's platform](https://github.com/NixOS/nixpkgs/blob/4d7faaa8e9350888c5707a4b2534ca1cb5917701/pkgs/development/go-modules/generic/default.nix#L217).
