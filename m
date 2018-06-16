From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Sat, 16 Jun 2018 21:14:45 +0000
Message-ID: <39225.c397839199@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-397839199
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm planning to test this on 4.17+ but was wondering if anyone can provide guidance on how to workaround the "incompatibleKernelVersion" problem?

Trying to do this as an overlay:

```
self: super:
{
  zfsUnstable = super.zfsUnstable.overrideAttrs (old: {
    incompatibleKernelVersion = null;
  });
}
```

So far no luck - would appreciate if anyone could help with this so I can hopefully get some debugging done and get this one resolved! :+1:
