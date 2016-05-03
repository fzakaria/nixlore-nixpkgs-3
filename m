From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Tue, 03 May 2016 22:21:16 +0000
Message-ID: <15095.c216682279@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216682279
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it is safe to use the attribute name `override`?

I considered using `extend` instead (as I'll refer to it below), per my rationale above.

> Lastly, I'm not sure what `makeObject` brings to the table versus the existing `fix'` function. Can't we simply define a library function:
> 
> ```
> lib.overrideObject = ext: obj: fix' (lib.extends ext obj.__unfix__)
> ```

I'll have to give that some thought, and see if that addresses the other things I'd like:
- An intuitive interface (preferably similar to the `override` given by `callPackage`)
- A way to compose `override` and `extend` while preserving the "effects" of both.

Gotta run now, I'll give me thoughts in a little bit.
