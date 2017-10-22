From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono on OSX Sierra: Can't find custom attr constructor image
Date: Sun, 22 Oct 2017 10:05:39 +0000
Message-ID: <30676.c338465916@nixpkgs.nixlore.dev>
In-Reply-To: <30676@nixpkgs.nixlore.dev>
References: <30676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30676#issuecomment-338465916
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about F#, but running with `MONO_LOG_LEVEL=debug` shows some more useful info. Because mono and fsharp are different packages it doesn't know where to find the libraries.
```
Mono: The following assembly referenced from /private/tmp/mono-hello/hello.exe could not be loaded:
     Assembly:   FSharp.Core    (assemblyref_index=1)
     Version:    4.4.0.0
     Public Key: b03f5f7f11d50a3a
The assembly was not found in the Global Assembly Cache, a path listed in the MONO_PATH environment variable, or in the location of the executing assembly (/private/tmp/mono-hello/).

Mono: Failed to load assembly hello[0x7f9c2cf14430]

Mono: Could not load file or assembly 'FSharp.Core, Version=4.4.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a' or one of its dependencies.
```
If you set `MONO_PATH` it works as expected.
```
$ MONO_PATH=$(nix-build '<nixpkgs>' -A fsharp)/lib/mono/4.5 mono hello.exe
Hello World
```
For other languages this is solved with a [`withPackages`](https://nixos.org/nixpkgs/manual/#environment-defined-in-separate-.nix-file) helper that creates a version of the interpreter/compiler that's aware of the dependencies.
