From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Mon, 25 Jun 2018 16:46:25 +0000
Message-ID: <20270.c400018885@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-400018885
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> gcc.cc.meta.name
"gcc-7.3.0"

nix-repl> gcc.meta.name
"gcc-7.3.0"

nix-repl> stdenv.cc.meta.name
"gcc-7.3.0"

nix-repl> stdenv.cc.meta.description
"GNU Compiler Collection, version 7.3.0 (wrapper script)"
```

I’m actually not sure what should be documented in this case. The `cc` attribute is more of a Unix convention for a C compiler with a semi-conventional interface and nixpkgs mirrors that in some places, e.g. `stdenv` has it, the `gcc` one is just `gcc` itself, so I’m not sure how useful that is.

Also bear in mind that the cross-compilation setup complicates this further. If anything, some attributes should be *removed*, to not lead to buggy packages.
