From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Fri, 10 Aug 2018 09:09:32 +0000
Message-ID: <44136.c412025029@nixpkgs.nixlore.dev>
In-Reply-To: <44136@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#issuecomment-412025029
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rename `assertMsg` to `withMessage`

I thought about that and am open to changing the name(s).



> I think `assertOneOf` should not exists

Yeah, it’s pretty specific and should be generalized sometime, but I think it’s a good and pragmatic start. We can deprecate it or supersede it once we have figured out something more general.



> assert = p: if p then null else throw "assert";
> assertWithMsg = p: m: if p then null else throw m;

Can you create a minimal working example? I don’t see how that could work in practice.
