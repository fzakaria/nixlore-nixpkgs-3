From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix{d,f,t}: migrate to by-name
Date: Mon, 22 Jun 2026 02:21:44 +0000
Message-ID: <534012.rc3449489801@nixpkgs.nixlore.dev>
In-Reply-To: <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev> <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012#discussion_r3449489801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260622022144.YkwmyWS2fUjcYa0f8EYo9vo2IRawR25pdXGX2p1bPAE@z>

> diff --git a/pkgs/by-name/ni/nixf/package.nix b/pkgs/by-name/ni/nixf/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      inclyc
> +      Ruixi-rebirth
> +      aleksana
> +      redyf
> +    ];
> +    mainProgram = "nixf-tidy";
> +    platforms = lib.platforms.unix;

```suggestion
    inherit (nixd) license maintainers platforms;
    mainProgram = "nixf-tidy";
```
