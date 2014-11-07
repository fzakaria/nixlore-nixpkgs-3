From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distributed-process-platform: add package
Date: Fri, 07 Nov 2014 23:53:27 +0000
Message-ID: <4881.c62232813@nixpkgs.nixlore.dev>
In-Reply-To: <4881@nixpkgs.nixlore.dev>
References: <4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4881#issuecomment-62232813
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug there which I've fixed with recent PR, which breaks building with HsColour and so documentation. The next commit to this fix is Hackage's version.

`rm Setup.hs` was necessary because (if I understood everything right) we are trying to build it with GHC, and it expects to be runned on its own (with runhaskell). Here's the file:

```
#!/usr/bin/env runhaskell
> import Distribution.Simple
> main = defaultMain
```
