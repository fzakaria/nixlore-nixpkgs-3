From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Wed, 30 Sep 2026 10:38:38 +0000
Message-ID: <543787.rc4143655307@nixpkgs.nixlore.dev>
In-Reply-To: <543787.patch.c6cd5d856a0d@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev> <543787.patch.c6cd5d856a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#discussion_r4143655307
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930103838.nGFJ_KKoIzmEHXDNaFWxiuSFCa3SHeLViOIcbp4inmA@z>

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1224,10 +1224,19 @@ Example removing all references to the compiler in the output:
> 
>  ### `runHook` \<hook\> {#fun-runHook}
> 
> -Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`.
> +Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`. Execution aborts on the first failing hook.

How about showing the pattern in an example? 

```suggestion
`runHook preBuild` runs, in order:

1. `preBuild` 
2. each entry in `preBuildHooks`

It stops at the first failure.

Likewiese, `runHook envHook` runs `envHook`, then each entry in `envHooks`
```
