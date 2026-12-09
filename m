From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: add darwin support; calibre: add custom update script; calibre: add debtquity as maintainer
Date: Wed, 09 Dec 2026 07:11:24 +0000
Message-ID: <599133.c7543375950@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133#issuecomment-7543375950
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209071124.4R9pM3zkruAo0nEBE1XLAIiO7HAUcV1grYJKB1UybsE@z>

> The main concern I have right now is just that this confuses whether the calibre itself is built from source or from upstream builds. 

Defining `meta.sourceProvenance` should alleviate this concern. Something like:

```
meta.sourceProvenance =  lib.optional stdenv.hostPlatform.isLinux [ lib.sourceTypes.fromSource ]
++ lib.optional stdenv.hostPlatform.isDarwin [ lib.sourceTypes.binaryNativeCode ];
```

> Would it be feasible to, instead of changing the derivation depending on the platform, you add a new calibre-bin package that exclusively pulls from upstream builds? This makes it easier to maintain, and clearer for users what they're getting. I'd happy to be added as a maintainer to such a new package.
> 
> Edit: Would also avoid the need for a new custom update script
> Edit 2: For reference, ghostty does this too, they can't build it on macOS with Nix, so they just have a ghostty-bin package which they use for macOS support.

It's a reasonable ask and does "feel" more maintainable. But have seen conflicting opinions on this pattern. At least one committer mentions having platform specific packages is "highly discouraged" [1].

[1] https://github.com/NixOS/nixpkgs/pull/558123#pullrequestreview-5167764288
