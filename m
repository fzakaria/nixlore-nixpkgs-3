From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 07 Jun 2018 16:42:39 +0000
Message-ID: <39580.c395487886@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395487886
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caveat: I'm not some kind of nix decision maker, just leaving my 2 cents.

Technically / in terms of the code, this seems fine, but I think there are some policy/development strategy questions we need to answer before we mainline a change like this:

* Currently, most packages have one configuration. There are exceptions, but usually if a package builds and runs on hydra, we know it's put together correctly. How are we going to approach testing changes if there's an explosion of configuration options?
Having a robust testing infrastructure in Hydra is one of the reasons we are able to get by with so few developers and still remain reasonably up to date.
I am concerned that adding a wide variety of untested configurations would end up generating a large number of (valid) bug reports that need to be triaged and fixed.
Approaches I can see are:
  * Only test the "defaults", e.g. with the `options` record empty.
  * Test every global set of options which is "compatible" (I think this is computationally implausible)
  * Have some set of endorsed `options` records which are tested
* If we permit different options for a package than the global setting, is it broken/incorrect behavior for a package to fail in that case? For example, if we had a `withKrb` flag for Kerberos support, and I have it on globally, but off for a package via an override, it could receive a header from the dependency which referenced a Kerberos header. Depending on the build system, this could do any of:
  * Error out, if it's not using `pkg-config` or similar to inherit search paths
  * End up linking Kerberos in anyways, but not have support on the interface layer
  * End up with full Kerberos support
Are any of these allowed? All of them? How do we deal with this?
* Which packages will be present in the NixOS cache? The Gentoo USEflags approach largely makes sense because everyone is going to be building locally on a heterogeneous background anyways, so configuration explosion was always a problem. In our case, most users use the cache for most packages, manually building only the more esoteric packages or ones they need bleeding edge versions of.
This is not necessarily a problem that needs a complete solution, but again, we'd need some kind of policy on which versions of packages would be cached.

Overall, I like the idea, and I miss `USE` from Gentoo. However, I would hope that in getting the flags ourselves, we don't inherit Gentoo's testing difficulties.
