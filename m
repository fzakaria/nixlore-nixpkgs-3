From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Thu, 29 Sep 2016 00:37:41 +0000
Message-ID: <18861.c250340808@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-250340808
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a last resort.  It's not RPATH..  As far as I can tell it's stuff like DRI_DRIVER_INSTALL_DIR, which comes from autoconf and is compiled to a string literal.  It's possible that some of it can be overridden by environment variables, but that's not very nix-friendly either.

Now that the replaced paths are guaranteed to be the same length, it should be pretty safe (/run/lib vs /usr/lib).  Is this an ok way of using /run/?  It seems better than trying to create a /usr/lib, if that's even possible.

The problematic replacement was:

```
/usr/lib/i386-linux-gnu => 
/run/opengl-driver-32/lib
```

Even replacing with /run/ paths is kind of hacky.   It should really be using /nix/store/, but obviously those are far too long.
