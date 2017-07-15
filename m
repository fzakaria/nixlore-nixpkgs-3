From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 15 Jul 2017 01:22:11 +0000
Message-ID: <27319.c315500024@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315500024
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've looked through this pretty extensively, and it all looks good to me.

I see from your example:

```
obj.overridePackage (output: self: super: { args = super.args // {b = self.val.a;}; })
```

It's apparent that `overridePackage` can serve the purpose of both `override` and `extend`, and solves the issue I was trying to address in https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216114459 (where I wanted a way to allow for extensions to refer to the package/package-set's original input arguments), at the expense of being a bit more verbose than either. And for completeness, it looks like you could also elide existing attrs in either case, should the need arise, which is nice new feature. I suspect that `override` and `extend` will suit 99% of use cases, while `overridePackage` makes possible that last 1%, so I think the flexibility justifies the interface. Very nice work!

I don't want to bike-shed too much, but I do wonder if we can come up with more intuitive name. I've been pushing for a change in vernacular for a while now, where `override` would indicate changing input arguments whereas `extend` allows for modification of a resulting package/-set. I don't know where that leaves us for naming what is essentially both in one, though. Considering that it applies equally well to both individual packages and sets of packages, the "Package" in `overridePackage` might be a little misleading.
