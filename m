From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Mon, 03 Sep 2018 12:08:16 +0000
Message-ID: <45933.c418096314@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-418096314
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate that behaviour:
````
nix-repl> hello.foo
error: attribute 'foo' missing, at (string):1:1

nix-repl> hello2 = hello.overrideAttrs (old: { passthru = (old.passthru or {}) // { foo = (old.passthru.foo or []) ++ [1]; }; })   

nix-repl> hello2.foo
[ 1 ]

nix-repl> hello3 = hello2.overrideAttrs (old: { passthru = (old.passthru or {}) // { foo = (old.passthru.foo or []) ++ [2]; }; })     

nix-repl> hello3.foo 
[ 1 2 ]
````
