From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 21:57:13 +0000
Message-ID: <75798.rc361815602@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.207db019cefd@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.207db019cefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361815602
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -162,6 +162,10 @@ in {
>      # --disable-shared flag
>      stdenv = super.stdenv;
>    };
> +  arrow-cpp = super.arrow-cpp.override {
> +    static = true;

Need to fix an eval error:
```suggestion
    enableShared = true;
```
