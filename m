From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Tue, 03 May 2016 22:06:22 +0000
Message-ID: <15095.c216679135@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216679135
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: eta-contraction and such -- yeah, I've been a little exhausted lately. Brain isn't firing on all cylinders :).

> The main difference is that `makeObject`'s `override` attribute is available at class definition time via `self.override`, but this seems more confusing than helpful.

I don't know if it's so much confusing as it is unhelpful (can't imagine someone will want to do `makeObject (self: /*...*/ self.override /*...*/)`).

> The other difference is that `__unfix__` is slightly more powerful as override is definable from `__unfix__` but I don't think think `__unfix__` is definable from override.

I think I agree with @Ericson2314's response to this: I don't think I've seen any use other than providing the whole `.override (self: super: { /*...*/ })` thing. Granted, I've already admitted to being a little groggy, so perhaps I've missed something that makes `__unfix__` in itself valuable. I guess the only case where `__unfix__` gets interesting is when used like `lib.fix (self: foo.__unfix__ (bar.__unfix__ self))`, though I can't really imagine a scenario where we want to compose two separate package sets in that way. It's quite possible that I'm not imaginative enough, or that `makeObject` would be rendered insufficient for some exotic non-package set purpose.

Thoughts, @roconnor?
