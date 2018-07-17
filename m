From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Tue, 17 Jul 2018 08:49:38 +0000
Message-ID: <42838.rc202941102@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc202940140@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc202940140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r202941102
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -77,7 +77,7 @@ rec {
>                 (modify depth snip x)) y;
>  
>    /* A combination of `traceVal` and `traceSeq` */
> -  traceValSeqFn = f: v: traceVal f (builtins.deepSeq v v);
> +  traceValSeqFn = f: v: traceValFn f (builtins.deepSeq v v);

it's not up to date. I've started modifying the code to adopt somewhat the module backend so it might be best not to review it now
