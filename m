From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki, chiaki-ng: run the wrapped nanopb generator directly
Date: Sat, 12 Dec 2026 21:50:41 +0000
Message-ID: <599542.rc4900820503@nixpkgs.nixlore.dev>
In-Reply-To: <599542.r6315655998@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev> <599542.r6315655998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542#discussion_r4900820503
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212215041.EgYd6dMd49mAF-S8BgQwbhvX782dOPYEganpDH1SZG8@z>

> diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
> @@ -40,5 +40,9 @@ stdenvNoCC.mkDerivation {
>                       "from nanopb.generator.nanopb_generator import *"
>  
>      wrapPythonPrograms
> +
> +    # Callers such as CMake run nanopb_generator.py with their own Python, so it
> +    # must stay a Python script; the patched script adds the module paths itself.
> +    mv $out/bin/.nanopb_generator.py-wrapped $out/bin/nanopb_generator.py

This drops the bash wrapper and what it set up:

1. **`protoc` is no longer on `PATH`.** b78e31ba9902 added `--prefix PATH` for protobuf so that `nanopb_generator.py` could find `protoc`. Without the wrapper, `nix shell nixpkgs#nanopb -c nanopb_generator.py foo.proto` fails with `FileNotFoundError: [Errno 2] No such file or directory: 'protoc'` unless the caller has its own `protoc`. #601544 covers this with `nanopb.tests.generator-py-without-protoc`.
2. **`PYTHONNOUSERSITE` is no longer set.** The `site.addsitedir` lines append nanopb's dependencies to the end of `sys.path`, so a `protobuf` in `~/.local` takes priority over the one nanopb was built against. Nix builds aren't affected because Python's setup hook exports `PYTHONNOUSERSITE=1`, but interactive users are. #601544 covers this with `nanopb.tests.generator-py-ignores-user-site`.

This also depends on makeWrapper's `.<name>-wrapped` file name, and it creates a wrapper only to undo it. Would it work to leave `nanopb_generator.py` out of `wrapPythonPrograms` and have it set up `PATH` itself? Another option is to keep the wrapper and have the CMake consumers call it as an executable.
