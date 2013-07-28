From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:04:41 +0000
Message-ID: <784.c21682499@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682499
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some build systems assume that all Boost installations use the tagged layout, so that all libraries have these "-gd-mt-gcc48-something" suffixes. As far as I know, our Boost expression has an `taggedLayout` argument that can be set to `true` if desired. Just pass

```
boost.override { taggedLayout = true; }
```

instead of `boost` to the package you're trying to build.
