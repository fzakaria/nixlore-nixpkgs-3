From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locate: `/var/cache/locatedb': No such file or directory
Date: Sat, 27 Aug 2016 13:57:07 +0000
Message-ID: <17397.c242918665@nixpkgs.nixlore.dev>
In-Reply-To: <17397@nixpkgs.nixlore.dev>
References: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397#issuecomment-242918665
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably we have to update `findutils` to change default path for locatedb:

```
    findutils = super.findutils.overrideDerivation (sup:{
      configureFlags = [ "--localstatedir=/var/cache" ];
    });
```

But one more patch to `updatedb` is required - `mkdir -p /var/cache` before any operations on DB file.
