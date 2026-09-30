From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Wed, 30 Sep 2026 10:24:33 +0000
Message-ID: <543787.rc4143550212@nixpkgs.nixlore.dev>
In-Reply-To: <543787.patch.c6cd5d856a0d@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev> <543787.patch.c6cd5d856a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#discussion_r4143550212
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930102433.zC70XYUfFR5y4hbbrV_9iNWH5lb2x7gU9CNM1ewz1o0@z>

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1224,10 +1224,19 @@ Example removing all references to the compiler in the output:
> [...]
> +Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`. Execution aborts on the first failing hook.
> 
>  For example, `runHook postHook` would run the hook `postHook` and all of the values contained in the `postHooks` array, if it exists.
> 
> +### `runOneHook` \<hook\> {#fun-runOneHook}
> +
> +Run all hooks that [`runHook`](#fun-runHook) would, but exit after the first successful hook.
> +Failing hooks are ignored.

Add one minimal but complete example here. I'd like to do the same to all hooks, but in a later PR.
