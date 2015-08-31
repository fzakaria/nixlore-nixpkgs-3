From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: accept `--argv0` flag
Date: Mon, 31 Aug 2015 10:58:09 +0000
Message-ID: <9562.c136335179@nixpkgs.nixlore.dev>
In-Reply-To: <9562@nixpkgs.nixlore.dev>
References: <9562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9562#issuecomment-136335179
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @vcunat said, the semantics of `argv[0]` is pretty poorly defined!

I said something above that I realize now is not quite right. If we call `makeWrapper` with

```
makeWrapper $old $new ...
```

then the `argv[0]` that is passed through is `$new`, not `$old`. Now, if `makeWrapper` is being invoked through `wrapProgram`, i.e. if we are wrapping a program "in-place", this is what we want. But, we have many "utility" wrappers in Nixpkgs where the intent is not to replace a program with its wrapped version, but to provide some extra function. For example, Conkeror wrapping Firefox. Another example is my very own `emacsWithPackages`, which the original `argv[0]` patch (embarrassingly) breaks!

To better address the most common uses of `makeWrapper` versus `wrapProgram`, I am going to:
1. revert to the old default `makeWrapper` behavior: don't set `argv[0]` at all, which has the effect of setting `argv[0]=$old`, and
2. make `wrapProgram` add an `--argv0` flag to pass-through `argv[0]`.

I think these options are what most people will want when they call `makeWrapper` versus `wrapProgram`. As evidence, I cite the fact that neither Firefox, nor `emacsWithPackages` will need to be patched if I implement this default behavior.

Comments? Objections?
