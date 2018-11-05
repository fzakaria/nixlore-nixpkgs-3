From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add writeOnly options to the module system
Date: Mon, 05 Nov 2018 10:07:47 +0000
Message-ID: <49766.c435820382@nixpkgs.nixlore.dev>
In-Reply-To: <49766@nixpkgs.nixlore.dev>
References: <49766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49766#issuecomment-435820382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR description to match the rename. It's `internalValue` now, to reduce the vocabulary size.

> The usefulness of this is a bit questionable if any module can still access values via `privateValue`.

I agree partially. Indeed any module *can* access the value, but no module author will use `internalValue` as their first choice to get their info. There module author will have to
 - try `config.foo`
 - read the error message
 - not be helped or convinced by the message
 - somehow learn about `internalValue`, digging through the module system, at which point they must already have endured significant pain from their original problem
 - make the choice to ignore all warnings

If someone really ends up there, they probably *really* needed the value.

If it were easy, I would have written `writeOnly` to enforce the encapsulation, but it is not. It requires that modules are treated differently, depending on their own options. So it will require more complexity and may have the risk of being more strict, potentially causing infinite recursion problems.
