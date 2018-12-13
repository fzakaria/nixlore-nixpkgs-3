From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Thu, 13 Dec 2018 00:43:21 +0000
Message-ID: <37252.c446799773@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-446799773
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch this is perhaps somewhat off-topic, but I read through `types-simple.nix`, and I found it rather tricky to understand the actual type checking code. Primarily, pulling the recursion out of `checkType` and into `cata` and `fmap` made the control flow egregiously difficult for me to follow, and `fmap` effectively changing the semantics of the nested types in-place was unexpected. In order to understand it, I ended up having to write a [version of it wihout either of those](https://gist.github.com/Shados/a51ab65b276310af22a29f461f255d46).

From the context, I gather that the design is based on ideas from category theory, and would (I assume) be easily comprehensible to people familiar with it. As a result, I am curious: are there other benefits in this specific instance to keeping the implementation so close to the abstract design?

Those comments notwithstanding, I *still* found it easier to understand than the existing module type system, and having a self-contained type system in place would be very useful.
