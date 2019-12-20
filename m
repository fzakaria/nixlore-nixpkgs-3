From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Fri, 20 Dec 2019 00:48:49 +0000
Message-ID: <75798.c567740773@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#issuecomment-567740773
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tobim I have tried your approach in the past (for [static-haskell-nix](https://github.com/nh2/static-haskell-nix)) and and found it forbiddingly much effort:
> 
>     * Some use cases need both static and dynamic libs. Static cally linking Haskell projects that also require TemplateHaskell (#61575) is an example.

I admit I did not consider TemplateHaskell while formulating my argument.

>     * `pkg-config` support does not always work correctly with split outputs, making it much harder to build things.

I'm not arguing for zlib-style split outputs though. I think static libs should live in the `pkgsStatic` attribute set and not in the top level `nixpkgs`. Then there won't be a problem with pkg-config. There are of course some libraries that always need to be static such as some unit testing frameworks, but they are normally hardcoded to that in their build scripts so that should not be an issue.

>     * Both `autoconf` and `meson` organise their build options such that you can turn on/off static/shared dependently of each other, thus mapping naturally to `enableShared`/`enableStatic`.

From the point of view of a nixpkgs user these options are implementation details that should be confined to the package expression, but abstracted away in the interface.
