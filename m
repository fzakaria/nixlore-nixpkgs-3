From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Wed, 30 Sep 2026 10:23:28 +0000
Message-ID: <543787.rc4143541929@nixpkgs.nixlore.dev>
In-Reply-To: <543787.patch.6045e1a31ac0@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev> <543787.patch.6045e1a31ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#discussion_r4143541929
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930102328.CaV7ayFxusgxkiY_N3RzmagRuj2U2Qu69P8KkGYrio4@z>

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1224,10 +1224,19 @@ Example removing all references to the compiler in the output:
> [...]
> +### `runOneHook` \<hook\> {#fun-runOneHook}
> +
> +Run all hooks that [`runHook`](#fun-runHook) would, but exit after the first successful hook.
> +Failing hooks are ignored.
> +
> +### `echoCmd` \<cmd\> \<args...\> {#fun-echoCmd}
> +
> +Print (but don't execute) a command and unambiguously mark word splits.

There is room for an example, show one ;) 

The amount of wording seems right. I am not a fan of using parenthesis in a flowing sentence.

For example could use:

```suggestion
Print a command without running it, [... ...]  so that argument boundaries are visible.
```
