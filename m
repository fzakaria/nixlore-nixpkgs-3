From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 30 Aug 2018 21:03:00 +0000
Message-ID: <45727.c417466306@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417466306
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In other words, you were forced to make a guess. The reality (when I last checked): in Nixpkgs it builds successfully and works on `x86_64-linux`, `aarch64-linux` and doesn't build on `i686-linux`, `x86_64-darwin` or `armv7l-linux`. Why should we have a workflow where the developer is forced to answer some question they cannot answer and are forced to guess random things?

At the risk of being pedantic, When I said about `meta.platforms` and `meta.broken` is an arbitrary choice, but not a guess. Fundamentally, I see no reason why the lkl *ought* not to work on all arches Linux does, leading me to say what I said. I'd then mark those ones were it doesn't work broken. This is inherently subjective, but that is different than an objective with missing information (a guess).

> Is that not the case? Since when? Where has this been discussed and documented? I certainly don't see anything in https://github.com/NixOS/rfcs.

I don't think using `meta.broken` like that is *against* any policy. But yes, the ramifications relating to `meta.available` are not spelled out. I rather just go with the compromise which does side-step this.
