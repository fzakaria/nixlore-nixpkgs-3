From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/generic-builder.nix: Fix C lib multiple inclusions
Date: Fri, 15 May 2020 12:15:20 +0000
Message-ID: <87881.c629201701@nixpkgs.nixlore.dev>
In-Reply-To: <87881@nixpkgs.nixlore.dev>
References: <87881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87881#issuecomment-629201701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout ! I didn't find that PR for some reason. It seems like at some point it solved the problem but it's back to creating a more informative error message instead.

> What exactly is the problem here?

Multiple packages may write links for the same C lib with the same name, causing the issue. I don't think this is a bug. If for example `cachix` adds `libnixstore.dylib` and `hercules-ci-agent` depends on `cachix` but also `libnixstore.dylib`, it will try to write a link that already exists.

> Why does this only happen on OSX?
> Why do we need to use this $out/lib/links directory?

The darwin linker puts a limit on the total size of the section that references dynamic libraries (correct my wording if needed). Putting them in the links directory means we can reference them with short names via `rpath`. This has been painstakingly iterated on by haskellPackages contributors.

> Why do we need to unprettify all package conf files?

I've seen a commit by infinisil in the git blame earlier talking about the reasons why. Basically we it's the best we have.

> Why is #84985 so much more complicated than this PR?

That PR also updates the package set, bumps ghcHEAD and has a lot of code to print a more useful error message. It doesn't actually solve #87880. It only provides a more detailed error message.

> How can I reproduce this locally?

This is detailed in #87880. To summarize, build [this gist](https://gist.github.com/roberth/39e450b211a485ae8418107781d3e56f) on macOS.
