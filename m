From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 14:11:23 +0000
Message-ID: <15095.c216245916@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216245916
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my mind, I like thinking of the open recursive functions as "classes" and the fixpoint of such "classes" as "objects" (which are really attribute sets).  See http://r6.ca/oop.nix.  I slightly prefer the name `newObject` to `makeObject`, but I'm not going to bikeshed over the issue  (edolstra doesn't seem to like the name Object at all even though it is one ;)

I wonder if it is safe to use the attribute name `override`?  If this is going to be general purpose than maybe we need to add more underscores around it, like `__override__`.

Lastly, I'm not sure what `makeObject` brings to the table versus the existing `fix'` function.  Can't we simply define a library function:

```
lib.overrideObject = ext: obj: fix' (lib.extends ext obj.__unfix__)
```

to override fixpoints that are defiend by `fix'`?
