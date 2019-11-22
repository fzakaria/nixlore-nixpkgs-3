From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim broken by recent (stdenv?) refactoring in master
Date: Fri, 22 Nov 2019 06:36:35 +0000
Message-ID: <73887.c557410391@nixpkgs.nixlore.dev>
In-Reply-To: <73887@nixpkgs.nixlore.dev>
References: <73887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73887#issuecomment-557410391
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing code is (...-stdenv-linux/setup: line 320):

```
314 # Add env hooks for all sorts of deps with the specified host offset.
315 addEnvHooks() {
316     local depHostOffset="$1"
317     shift
318     local pkgHookVarsSlice="${pkgHookVarVars[$depHostOffset + 1]}[@]"
319     local pkgHookVar
320     for pkgHookVar in "${!pkgHookVarsSlice}"; do
321         eval "${pkgHookVar}s"'+=("$@")'
322     done
323 }
```
