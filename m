From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Mon, 02 Oct 2017 19:03:04 +0000
Message-ID: <29661.c333632605@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-333632605
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the default unpackPhase will neatly handle creation of multiple source directories.

Usually, at least what I've seen, these things are handled with a custom unpackPhase that builds up the source tree as expected.

An example of this can be seen in the LLVM expression:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/5/llvm.nix#L33

Handling this directly would be rather neat, but AFAIK such infrastructure doesn't already exist.

---------

I'm imagining something like the following would be pretty neat:

```
srcs = {
  llvm = {
    src = fetchurl { ... };
    projects.compiler-rt = fetchurl { ... };
};
```

(with hopefully better syntax for cleanly expressing this sort of thing)
