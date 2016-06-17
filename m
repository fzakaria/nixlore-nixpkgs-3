From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TexLive: biber is not available
Date: Fri, 17 Jun 2016 13:58:41 +0000
Message-ID: <16294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16294
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `biber` command is not available.

@vcunat could you help me start writing it?

So far I have something like this inside `bin.nix`:

```
biber = stdenv.mkDerivation {
  name = "texlive-biber.bin-${version}";

  inherit (common) src;
  # hardcode to extraction path
  prePatch = "cd texmf-dist/source/bibtex/biber/biblatex-biber-2.4";

  buildInputs = [ perl ];

  buildPhase = "perl Build.PL --prefix=$out; ./Build build";
  installPhase = "./Build install";
  checkPhase = "./Build test";

};
```

but even the source files are unavailable. Could you let me know how to proceed? My guess is that biber.source is not ending in bin.nix, so we can not use it effectively.

Cheers!
## Technical details
- System: NixOS 16.09.git.c3d5a0a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.57c9997

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16294
