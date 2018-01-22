From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Mon, 22 Jan 2018 23:56:29 +0000
Message-ID: <34156.rc163107345@nixpkgs.nixlore.dev>
In-Reply-To: <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163107345
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18962,6 +18962,8 @@ with pkgs;
>  
>    snpeff = callPackage ../applications/science/biology/snpeff/default.nix { };
>  
> +  star = callPackage ../applications/science/biology/star/default.nix { };

`default.nix` is default path when calling a directory—do not specify it explicitly.

```
star = callPackage ../applications/science/biology/star { };
```
