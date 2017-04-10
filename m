From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Mon, 10 Apr 2017 14:29:01 +0000
Message-ID: <24772.c292966397@nixpkgs.nixlore.dev>
In-Reply-To: <24772@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#issuecomment-292966397
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp That seems reasonable to me.  What about then renaming `pkgsi686Linux` to `pkgs_i686`?  It's mostly used like:

```
androidenv = callPackage ../development/mobile/androidenv {
    pkgs_i686 = pkgsi686Linux;
};
```

I'm not sure what we gain from having the kernel in the name, when it's not there for `callPackage_i686`, `stdenv_32bit` etc.  It should probably also have a similar predicate to `stdenv_32bit`.  Perhaps we should even rename `stdenv_32bit` to match as well, and stick to a common suffix (_i686, -i686, _32bit, -32bit)?
