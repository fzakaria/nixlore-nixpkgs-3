From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki, chiaki-ng: run the wrapped nanopb generator directly
Date: Mon, 14 Dec 2026 14:31:29 +0000
Message-ID: <599542.rc4914583370@nixpkgs.nixlore.dev>
In-Reply-To: <599542.rc4900820503@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev> <599542.rc4900820503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542#discussion_r4914583370
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
> @@ -40,5 +40,9 @@ stdenvNoCC.mkDerivation {
>                       "from nanopb.generator.nanopb_generator import *"
>  
>      wrapPythonPrograms
> +
> +    # Callers such as CMake run nanopb_generator.py with their own Python, so it
> +    # must stay a Python script; the patched script adds the module paths itself.
> +    mv $out/bin/.nanopb_generator.py-wrapped $out/bin/nanopb_generator.py

Makes sense, I took your suggested approach. Thank you for the feedback!
