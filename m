From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Wed, 14 Oct 2026 07:13:05 +0000
Message-ID: <543787.rc4267809931@nixpkgs.nixlore.dev>
In-Reply-To: <543787.rc4143655307@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev> <543787.rc4143655307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#discussion_r4267809931
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014071305.X6WffTKYg0DQAoRWchLw5HhWtkOirmmy9R6MTZMkgVE@z>

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1224,10 +1224,19 @@ Example removing all references to the compiler in the output:
> 
>  ### `runHook` \<hook\> {#fun-runHook}
> 
> -Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`.
> +Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`. Execution aborts on the first failing hook.

While testing this I noticed that, apparently, it doesn't abort on the first failed hook at all. The code confirms this. I've tried to issue a fix for that, but since changes to `stdenv` rebuild the entire world I'm now stuck waiting for my machine to compile everything from scratch...

Are there tests for these functions somewhere already? Otherwise I hereby volunteer to write them, if you can tell me where to put them ideally.
