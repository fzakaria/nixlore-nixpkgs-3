From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 09:54:26 +0000
Message-ID: <55812.rc257168657@nixpkgs.nixlore.dev>
In-Reply-To: <55812.patch.728e17bfd1f2@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.patch.728e17bfd1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r257168657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -46,6 +46,10 @@
>  # Skip wrapping of python programs altogether
>  , dontWrapPythonPrograms ? false
>  
> +# Enable manylinux1 support in generated binaries, by providing the
> +# libraries listed in PEP 513 in LD_LIBRARY_PATH
> +, manylinux1 ? false

If adding this to our builder, then it would be a different `format`, like we have `wheel` and `flit`, except, it isn't either, it extends `wheel`. I'm of the opinion the builder is getting too big, and suggest instead a different approach which I'll add to the main thread.
