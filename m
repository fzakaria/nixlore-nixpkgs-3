From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Fri, 10 Aug 2018 13:43:52 +0000
Message-ID: <44136.c412086300@nixpkgs.nixlore.dev>
In-Reply-To: <44136@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#issuecomment-412086300
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> name

I'm wholeheartedly for changing it.

> the specific thing

I'm like really ewww about this, stuff like that will start being used outside of `nixpkgs` and getting rid of it gracefully will take two whole releases.

>> assert = p: if p then null else throw "assert";
>> assertWithMsg = p: m: if p then null else throw m;
>
> Can you create a minimal working example? I don’t see how that could work in practice.

Like I said, you would need a patched nix for that. I mean nothing prevents nix from intepreting

```
assert false; "test"
```

more or less as

```
let
  nonBultinAssert = p: if p then null else throw "assert";
  assertWithMsg = p: m: if p then null else throw m;
in bultins.seq (nonBultinAssert false) "test"
```
