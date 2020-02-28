From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Fri, 28 Feb 2020 18:40:54 +0000
Message-ID: <81029.c592668202@nixpkgs.nixlore.dev>
In-Reply-To: <81029@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#issuecomment-592668202
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > in the Python derivation? Don't they result in the same derivation?
> 
> IIRC, no. different outputs will be exposed at different stages, so headers will be available during build, but not runtime.

Thanks, I learned something new today :+1:. I was under the wrong impression due to `nix repl`:

```
nix-repl> sentencepiece
«derivation /nix/store/6ljlm4vp6mjr6p78w4bnia9k53kdjgrf-sentencepiece-0.1.85.drv»
nix-repl> sentencepiece.dev
«derivation /nix/store/6ljlm4vp6mjr6p78w4bnia9k53kdjgrf-sentencepiece-0.1.85.drv»
```

Which I guess is true, because the outputs come from the same derivation. But for some reason this pretty printing led me to believe that they only evaluate to different things in certain contexts (e.g. in string interpolation). But of course, they are different:

```
nix-repl> foo = sentencepiece.dev
nix-repl> foo
«derivation /nix/store/6ljlm4vp6mjr6p78w4bnia9k53kdjgrf-sentencepiece-0.1.85.drv»
nix-repl> foo.outPath
"/nix/store/xmza2ajh2gj0hdrq8j5lbqwvfbx5n7bi-sentencepiece-0.1.85-dev"
```

I'll update the PR.
