From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Remove bash-ism in setup-hook.sh
Date: Mon, 07 Jul 2014 14:44:02 +0000
Message-ID: <3204.c48187439@nixpkgs.nixlore.dev>
In-Reply-To: <3204@nixpkgs.nixlore.dev>
References: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204#issuecomment-48187439
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is practically the same as #3053.

I didn't know about that one. Thanks for pointing it out to me. Though, in my opinion, that one is a bad change. It doesn't fix the actual issue (namely that `-v` is an invalid parameter to `test`), and (at least in theory) it causes an unnecessary second execution of `test`. `-a` is perfectly valid and documented in the man-page of `test`.

```
   EXPRESSION1 -a EXPRESSION2
      both EXPRESSION1 and EXPRESSION2 are true
```

`-v` on the other hand is not a valid parameter to `test`, it only works in bash, because in bash `test` is a shell builtin.

In it's current state that condition is not really valid code, it just happens to work. My suggestion is the following. Either, you stick to the bash way, but then you should replace `[` by `[[` to be explicit about using a bash builtin.

```
if [[ -z "$dontUseCmakeConfigure" && ! -v configurePhase ]]
```

Or, you go the `sh` way. My pull request is one way of doing this in `sh`.

Either way...

> The setup hooks are only meant to be executed inside builders, where we supply our own exact version of bash. 

That means there is an issue with `myEnvFun`? The loader of `myEnvFun` [explicitely refers to `sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/my-env/loadenv.sh#L1). That implies to the naive user (like me) that whatever is included should work in vanilla `sh`.
