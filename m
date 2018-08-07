From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Tue, 07 Aug 2018 15:12:31 +0000
Message-ID: <44601.c411092134@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-411092134
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this just a less generic version of `functionTo` that existed before 4ff1ab5a56f1280d2de319ad4eb4b2796e07ed35?

In https://github.com/NixOS/nixpkgs/pull/11866/files#r48413164 @nbp writes on the topic:

> no function should be allowed in the module system!
> Function should be forbidden by default [...] because they are impossible to document properly, and to introspect statically.

I disagree, IMHO function (X → Monoid) is as good a Monoid as any other and hence `types` should provide such an instance. While I agree that overusing `functionTo` in a module system isn't good, that type is pretty useful.

In short, we revived it SLNOS by reverting the above commit. This PR shows that there are uses even in pure NixOS. I think you should just revert 4ff1ab5a56f1280d2de319ad4eb4b2796e07ed35 instead.
