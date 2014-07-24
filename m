From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix binutils build on osx
Date: Thu, 24 Jul 2014 20:38:34 +0000
Message-ID: <3362.c50074657@nixpkgs.nixlore.dev>
In-Reply-To: <3362@nixpkgs.nixlore.dev>
References: <3362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3362#issuecomment-50074657
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is because of phantomjs:

```
  phantomjs = callPackage ../development/tools/phantomjs {
    stdenv = if stdenv.isDarwin
      then overrideGCC stdenv gccApple
      else stdenv;
  };
```

if I remove everything inside the `{}`, phantomjs builds ok and doesn't incur a dependency on binutils. Not sure of the motivation here.
