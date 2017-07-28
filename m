From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Fri, 28 Jul 2017 19:04:14 +0000
Message-ID: <27427.c318737198@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-318737198
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I think about it the more I like the '\0'. However, mixing ' '
and '\0' doesn't feel right, I agree. The solution is to allow '\0' xor
' ' (not both) in a single file.

> Down the road, when Nixpkgs has been using the new deliminator for a
> major release or two, we can *then* stop accepting it on read---a
> breaking change but one causing little breakage in practice.

I would prefer if nix/buildEnv would start complaining about the ' '
early (something like "Your environment is using a package `${name}'
with a package metadata format that is deprecated. Please upgrade
`${name}' or remove it from your environment.").

Also, there's a case of really old nix trying to use internal buildenv
with a new package format (use case: build on a testing machine with a
new nix, copy closure to a stable production machine, `nix-env -i` the
result).

I see no graceful way to handle that except make packages to have a kind
of "metadata version" which nix should start checking as soon as
possible.
