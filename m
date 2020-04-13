From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypandoc: unstable-2018-06-18 -> 1.5
Date: Mon, 13 Apr 2020 11:56:12 +0000
Message-ID: <85131.rc407444541@nixpkgs.nixlore.dev>
In-Reply-To: <85131.rc407437936@nixpkgs.nixlore.dev>
References: <85131@nixpkgs.nixlore.dev> <85131.rc407437936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85131#discussion_r407444541
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -3,21 +3,21 @@
> [...]
>  
>    postPatch = ''
>      # set pandoc path statically
>      sed -i '/^__pandoc_path = None$/c__pandoc_path = "${pandoc}/bin/pandoc"' pypandoc/__init__.py
>  
>      # Fix tests: requires network access
> -    substituteInPlace tests.py --replace "pypandoc.convert(url, 'html')" "'GPL2 license'"
> +    substituteInPlace tests.py --replace "pypandoc.convert_file(url, 'html')" "'GPL2 license'"

Skipping also kinda does defeat its purpose :) Anyways, I reworked it to skip the test now, hopefully the `sed` call doesn't break in the future.
