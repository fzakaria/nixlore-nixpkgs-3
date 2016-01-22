From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My build expression for pandoc 1.16.0.2 doesn't work on release-15.09
Date: Fri, 22 Jan 2016 16:59:08 +0000
Message-ID: <12547.c173977225@nixpkgs.nixlore.dev>
In-Reply-To: <12547@nixpkgs.nixlore.dev>
References: <12547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12547#issuecomment-173977225
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

I did start with pandoc 1.16 from nixpkgs. The compilation fails as incorrect versions of pandoc-types and cmark are picked up.

nix-env -iA nixpkgs.haskellPackages.pandoc_1_16

```
Dependency cmark -any: using cmark-0.4.1
Dependency pandoc-types -any: using pandoc-types-1.12.4.7
...
src/Text/Pandoc/Shared.hs:385:22:
    Not in scope: data constructor SoftBreak
```

regards,
Venkat
