From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do functors work?
Date: Sun, 05 Jun 2022 05:06:10 +0000
Message-ID: <11233.c1146742721@nixpkgs.nixlore.dev>
In-Reply-To: <11233@nixpkgs.nixlore.dev>
References: <11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11233#issuecomment-1146742721
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that this is the oldest thread of all time, but this is the top search result hit for "nix __functor" every time. I optimistically plan to improve the manual's docs, but in case I forget I wanted to post this snippet.

```
nix-repl> adder = { __functor = self: y: if builtins.isInt y then self // { x = self.x + y; } else self.x; x = 0; }
nix-repl> adder 1 2 3 4 {}                                                                                          
10
nix-repl> adder 1 2 3 {}                                                                                          
6
nix-repl> adder 1 2 3 4                                                                                             
{ __functor = «lambda @ (string):1:16»; x = 10; }
```
Sadly the manual's example honestly doesn't show a situation where `__functor` is useful - they basically just show that you can convert a set to a function, but considering we use destructured argument sets all the time it doesn't help readers understand why `__functor` is necessary.

What makes functors useful is currying, specifically how they interact with commands like `nix build`; but for a blurb this illustrates a "realer" use case without getting into the weeds.
