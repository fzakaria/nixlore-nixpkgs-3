From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:37:43 +0000
Message-ID: <550761.c5231804576@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-5231804576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809133743.ZLdg3hwmHRxpTteWfuyo6IHZhEy71RPb5qIoPMKMBmU@z>

> How would you suggest I implement this? I don't like the repetition either, but especially with the references of modules to their own native package I don't know how to do it. Should it be a `setupHook` of some sort?

A `passthru.propagatedCmakeFlags` could work if we prefer to stay in evaluation land. Example:

```nix
passthru.propagatedCmakeFlags = [
  "-DQt6QuickTools_DIR=${lib.getLib finalAttrs.finalPackage}/lib/cmake/Qt6QuickTools"
];
```

In comparison, a `setupHook` will be a bit more verbose and maybe a bit more Nixpkgs idiomatic, but would require adding (per the above example) `qtdeclarative` to `nativeBuildInputs` in order for the above `cmakeFlag` to be propagated.
