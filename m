From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Fri, 30 May 2025 14:55:38 +0000
Message-ID: <61575.c2922622291@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2922622291
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because with just pkgsStatic there's no way to capture intent

That might be the core issue. Maybe those package sets should have been named after their intent. So `pkgsRedistributable` or `pkgsFast` would convey that more.

> My objections are mostly coming from the fact that the set is called pkgsStatic, and so making it deliberately not static seems broken to me.

I fully get that and part of me thinks the same. On the other side, even leaving the discussion about intent out, `pkgsStatic` could mean both "try to do as much as possible with static linking" or "forbid anything else than static linking". So even the word static alone doesn't necessarily exclude my proposal.

Yes, it's not "clean". And a legitimate question is: If we do this, what will be next?

---

An entirely different approach would be to.. try to patch musl and add dlopen for libc.a. I think all the problems mentioned in https://www.openwall.com/lists/musl/2012/12/08/4 are about different versions of libraries clashing, but we can control that with Nix!
