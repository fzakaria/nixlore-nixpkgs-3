From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, nixos: fix module aliases in presence of defaults
Date: Thu, 07 Jun 2018 15:18:58 +0000
Message-ID: <40418.c395459482@nixpkgs.nixlore.dev>
In-Reply-To: <40418@nixpkgs.nixlore.dev>
References: <40418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40418#issuecomment-395459482
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for a review!

> This should be `fromOpt` and not `toOpt`. We want to warn uses of the renamed option, not uses of the new option.

Oops, fixed.

> This sounds like `mkAliasAndWrapDefinitions (setAttrByPath to) fromOpt` ?

Yep.

> I do not mind the changes, but I do mind about the use case.
>
> Using `mkRenamedOptionModule` for non-option target will provide misleading documentation (`Alias of <option>…</option>`) suggesting that it exists a target option, which would not be documented anywhere.

The use case is that you had an old option "foo" that now maps to "bar.foo", but "bar" has some other default value. It is uncommon thing to do, but when you have to do this (like for rspamd) current behavior is very confusing (and wrong).

I read "alias of X" as "sets X to a given value when set", which is exactly what it now does, as opposed to "sets X to a given value when set, overrides the default either way", which is what it did before.

> I think you should fallback to manual handling of such renaming for such cases.

I feel that would mean that every such use case would have to copy-paste pieces of this `doRename` across nixos (or do something even stranger like #40434 does, for example).

Anyway, let's not merge this yet. I want to test the new fixed version (I'm pretty sure it should work, but better safe than sorry).
