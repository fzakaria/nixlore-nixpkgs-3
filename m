From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 17:29:50 +0000
Message-ID: <51971.c447395067@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447395067
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This post](http://www.well-typed.com/blog/9/) from Well Typed has a good overview. The relevant bits:

> This can work ok but only if packages B and C do not expose types defined in D in their interfaces. If they do then package A will not be able to use functions from B and C together because they will not be working with the same type. That is you'll get a type error.

From Haskell's point of view, the "same" definition in two different packages is actually two totally separate definitions that are namespaced implicitly. If you try to use a type from one version of a package in a function that expects the other, you will get a type error:

```
Couldn't match expected type `bytestring-0.9.0.4:Data.ByteString.ByteString'
against inferred type `bytestring-0.9.0.1:Data.ByteString.ByteString'
```

From the language's point of view, this is no different from using `ByteString` from `Data.ByteString.Lazy` in a context that expects `ByteString` from `Data.ByteString`, except it happens because the *package* is different rather than the *module*.

This is the failure case for linking two different versions of the same dependency: code that looks like it should compile won't because the *implicit* package namespace of two types is different. This behavior is confusing for less experienced Haskellers because you normally don't have to think about different versions of the same package as different namespaces—which is why there is a warning—but the resulting behavior *is* consistent and is manageable if you understand what's going on.
