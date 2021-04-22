From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Thu, 22 Apr 2021 09:50:59 +0000
Message-ID: <75079.c824701451@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-824701451
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing indeed, `LD_PRELOAD` works, as does `nixGLNvidia` which I've been using.

This approach, however, means that on non-NixOS systems we just offload the job of runtime configuration (like solving dynamic linking issues) to the end user. This is a significant extra mental burden. In fact, Nix makes it even harder to set up the runtime environment on non-NixOS systems, as one now needs to _manually_ take care of paths to ~~all libraries, including `glibc` and `libstdc++`~~ all `dlopen()`-ed libraries to satisfy the custom linker.[^1]

This also, for example, complicates use-cases similar to using nix-provided pytorch in jupyterhub kernels (which don't inherit the environment from Nix). Each time one deals with a program similar to jupyterhub's spawners, one needs to allocate much attention to wrapping downstream programs carefully (in case of `ipykernel` - ensuring that `kernelspec` refers to the wrapped python interpreter)

This obviously goes out of scope of the github issue at hand, but I really think we need some tooling for configuration of the runtime

Thanks

[^1]: _(And of course we always "do" take care of that, except sometimes by assuming things will just magically match and work with the global `/lib`, and of course it's better to be explicit (as Nix) than implicit, but it's also a fact that the amount of stuff we can handle manually is super limited, so we need automated inference of those "explicit runtime configurations")_

EDIT: I totally messed up describing the paths issue, but you get the idea:)
