From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Tue, 31 Dec 2019 04:39:58 +0000
Message-ID: <72074.c569862531@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-569862531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have cherry picked most of current-stdenv-compatible changes into staging, fixing some minor typos and oversights and hopefully not introducing to many new ones. What should remain here, for the most part, are the trivial `env.` additions, and the changes to stdenv itself.

It would be great if we could merge a trivial env shim into `mkDerivation` on master that would allow us to move the `env.` changes out of this PR and focus solely on the breakage. Not sure what should happen when the same attr is passed to both `mkDerivation` directly and through `env`, though.

It might also be interesting to add some kind of structured counterpart to `env.NIX_CFLAGS_COMPILE` etc. But not sure if it is worth the effort.

Also, I do not understand the [current error](https://gist.github.com/GrahamcOfBorg/27654479a78d4bc9096b438c5cfccc26) – why would `builtins.isPath` complain about “attribute 'isPath' missing”?
