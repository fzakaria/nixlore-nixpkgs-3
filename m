From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 30 Aug 2018 16:39:18 +0000
Message-ID: <45727.c417385387@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417385387
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> How do I know a priori whether a package is "ought to build" on a given platform?

> Yes, this is matter of taste. The README mentions Ubuntu and Windows, so I'd say lkl ought to work everywhere, though it may be broken on Mac.

In other words, you were forced to make a guess. The reality (when I last checked): in Nixpkgs it builds successfully and works on `x86_64-linux`, `aarch64-linux` and doesn't build on `i686-linux`, `x86_64-darwin`or `armv7l-linux`. Why should we have a workflow where the developer is forced to answer some question they cannot answer and are forced to guess random things?

As far as I am aware, the rules for changing `meta.platforms` has been basically: if you find some package failing to build on platform `foo` and `foo` is in `meta.platforms`, then you remove `foo` from it. If you try compiling a package on a platform `foo` which is not in `meta.platforms` and it success (like, maybe upstream has added support for platform `foo` since the last time someone attempted to build the package for `foo`), then you add `foo` to `meta.platforms`.

Is that not the case? Since when? Where has this been discussed and documented? I certainly don't see anything in https://github.com/NixOS/rfcs.
