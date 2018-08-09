From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Thu, 09 Aug 2018 10:39:47 +0000
Message-ID: <44136.c411715188@nixpkgs.nixlore.dev>
In-Reply-To: <44136@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#issuecomment-411715188
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I think, syntactically, with current nix it would be nice to rename `assertMsg` to `withMessage` or something:

```
assert withMessage pred message
```

or

```
assert predWithMsg pred message
```

That function is `trivial`, btw. Should be reusable for other stuff like warnings too.

- I think `assertOneOf` should not exists, it does type checking for a specific type, I think we need to make `types-simple` to check the whole of NixOS, replace `types` with `types-simple` (I plan to get to that the next week), and then make a general type checking assert using those.

- Also, wouldn't it be nice if `assert` was a library function? We could then just define `assertWithMsg` too.

I think this should be pretty easy to do too. If we were to interpret top-level nix expression `a; b` as `seq a b` and define

```
assert = p: if p then null else throw "assert";
assertWithMsg = p: m: if p then null else throw m;
```

then `assert false; whatever` does exactly what you would expect. Migration paths is a bit tricky, though.

@edolstra, thoughts?
