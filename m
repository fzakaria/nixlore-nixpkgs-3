From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 28 Mar 2016 11:12:20 +0000
Message-ID: <10851.c202343589@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202343589
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> Hmm, I wonder if the security workflow could be tweaked so that `self.chicken` vs. `chicken` doesn't matter. It's a bit non-intuitive, as I think the set should feel as "recursive attrset that can have parts overrided". And IMO for normal evaluation it is the same as we have a fixed point (tested with chicken at least).

The reason why it fails is because the `patch` function is a `zipAttrs`, which will create the result for each attribute set once it has been computed.

So, the laziness issue is located at the resolution of the `.override` name.  We could work around this issue, if we knew what names were to be expected ahead of time, by doing something like:

```
  { inherit (merge) outPath drvPath override; }
```

Currently, the patching function use the merge operator, and as I complained many times before, this merge operator is not lazy enough, as `a // b` has to resolves the names of `a`, even if they are overwritten by `b`.

In the case of the `chicken` package.  Not using `self.chicken` here would be an aliased-package issue, as the bootstrap version would be taken from the non-fixed set of packages.  So, as this is the only issue which breaks the patching mechanism, I think the current patch is the best approach.  Now, if a valid use-case of that show-up to not be a security issue, then we can reconsider the patching mechanism to make it a bit more lazy.
