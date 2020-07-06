From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add libcxx for libcxxClang
Date: Mon, 06 Jul 2020 15:30:21 +0000
Message-ID: <54624.c654308484@nixpkgs.nixlore.dev>
In-Reply-To: <54624@nixpkgs.nixlore.dev>
References: <54624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54624#issuecomment-654308484
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this Darwin-only?
> > We previously had tests for this--were they failing? They seem to pass for me in my tree, FWIW.
> > I use `libcxxStdenv` for various things (including my system's `nix`) so I'm not sure what this is supposed to fix if it's not Darwin-only.
> > (regardless, is there a particular usage/scenario fixed by this? And should that be a test to ensure this works in the future?)
> 
> I completely agree, why does this not work on NixOS systems as well?
> I am pulling my hair out just trying to hack around on a clang-c example.
> 
> I love NixOS but it's times like this that I get really frustrated with it...
> 
> I'm not always in the mood to write up a whole `shell.nix` for a little throwaway example; `nix-shell -p clang` or `nix-shell -p llvmPackages.libclang` should "work out the box".
> 
> JFC I'm not criticizing the author, I'm asking why this behavior is only for Darwin?

`nix-shell -p clang` would be nice to work until this happens you may find the following shell functions useful to improve your workflow: https://github.com/direnv/direnv/wiki/Nix#shell-function-to-quickly-setup-nix--direnv-in-a-new-project
