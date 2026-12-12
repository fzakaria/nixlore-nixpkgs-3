From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki, chiaki-ng: run the wrapped nanopb generator directly
Date: Sat, 12 Dec 2026 21:50:41 +0000
Message-ID: <599542.rc4900820511@nixpkgs.nixlore.dev>
In-Reply-To: <599542.r6315655998@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev> <599542.r6315655998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542#discussion_r4900820511
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212215041.N5wAxN0LaMILdDMMiHUGN5kAH_fVX0zdN1sRYDeWCOw@z>

> diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
> @@ -40,5 +40,9 @@ stdenvNoCC.mkDerivation {
>                       "from nanopb.generator.nanopb_generator import *"
>  
>      wrapPythonPrograms
> +
> +    # Callers such as CMake run nanopb_generator.py with their own Python, so it
> +    # must stay a Python script; the patched script adds the module paths itself.

If the caller's Python is a different version from nanopb's, the `site.addsitedir` paths are still hard-coded to nanopb's build Python (`lib/python3.14/site-packages` today). A CMake project using python312 would load protobuf's 3.14 compiled extensions and process 3.14 `.pth` files, which can fail to import. Either this comment should say the script must run under nanopb's Python, or the approach needs to handle other versions.
