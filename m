From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 15:46:24 +0000
Message-ID: <85700.c617861005@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617861005
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark I see how that wrapping can be overridden with an overlay. Try to answer this question: What would a `tectonic` user think, on his next update, when he'll find out all of a sudden that one of his packages needs all of `texlive.combined`? Do you honestly think that's a sensible _default_ behavior? All this for the sake of "purity" for texlab's runtime environment? It's only a language server - It's behavior shouldn't be considered that sensitive in comparison to compilers.

Usually, wrapping is performed in order to make sure a package will be able to perform it's _basic_ functions out of the box (e.g [gopass](https://github.com/NixOS/nixpkgs/blob/0e4417f1185e2093eb4f084e144f49a66f701db9/pkgs/tools/security/gopass/default.nix#L1)). If there's an optional feature available only when another input is added to a wrapper, then adding a wrapper to Nixpkgs is a good idea (e.g [zathura](https://github.com/NixOS/nixpkgs/blob/0e4417f1185e2093eb4f084e144f49a66f701db9/pkgs/applications/misc/zathura/default.nix)).

In this case, the wrapper doesn't bring any improvement, for both tectonic and texlive users. Since the necessary binaries are usually available anyway in one's system - as it'd be sensible to assume if a user uses a texlive distro supported by texlab.
