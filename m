From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basename of current directory goes into derivation
Date: Sun, 02 Apr 2017 23:59:07 +0000
Message-ID: <24575.c291024457@nixpkgs.nixlore.dev>
In-Reply-To: <24575@nixpkgs.nixlore.dev>
References: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575#issuecomment-291024457
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is not related

@dezgeg I may not have been clear -- yes, I use `./.`, but that uses the `basename` of the directory, and then that goes into the `unpackPhase`.

It seems that I can work around it with

```
  # Make build dir name stable (independent from source dir basename, see )
  unpackCmd = "cp -rp $curSrc mystablename";
```

But that only works for things that use `mkDerivation` directly, e.g. it doesn't work for the current generic Haskell builder.
