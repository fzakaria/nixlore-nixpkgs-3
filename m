From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Thu, 23 Feb 2017 05:02:39 +0000
Message-ID: <18315.c281895354@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-281895354
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Feb 22, 2017 at 09:38:36AM -0800, teh wrote:

> @domenkozar - do you want to remove myEnvFun because it fulfills a similar role to `nix-shell`?
> 
> @jwiegley - I had a look at your public git repo and AFAICT you mostly use `myEnvFun` for getting some binaries into your path? Please correct me if that's not accurate :) 
> 
> I think that use case would be covered by e.g.:
> 
> ```
> nix-shell -p clang llvm
> ```

It contrast with myEnvFun it not allow to tie that to build process for
entrie system -- for example -- I have building load-env's scripts for
golang, haskell, ocaml and wine.

I definelly won't wait build/download when I do `load-env-golang`, and
moreover, I won't fix errors on this time. I have dedicated time for it,
when I update whole system.  (It only my own use cases, other folks can
have own).

So we need revamp myEnvFun, and possible rename to myInteractiveShell,
or likewise.
