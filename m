From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocl-icd: 2.2.10 -> 2.2.12 and move to GitHub
Date: Wed, 03 Jul 2019 12:50:35 +0000
Message-ID: <64201.rc299938379@nixpkgs.nixlore.dev>
In-Reply-To: <64201.rc299819516@nixpkgs.nixlore.dev>
References: <64201@nixpkgs.nixlore.dev> <64201.rc299819516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64201#discussion_r299938379
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -1,21 +1,24 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://forge.imag.fr/frs/download.php/810/${name}.tar.gz";
> -    sha256 = "0f14gpa13sdm0kzqv5yycp4pschbmi6n5fj7wl4ilspzsrqcgqr2";
> +  src = fetchFromGitHub {
> +    owner = "OCL-dev";
> +    repo = "ocl-icd";
> +    # Only doc changes since release version

Haha, I mean that there are only doc changes [between **2.2.12** and b5880e5](https://github.com/OCL-dev/ocl-icd/compare/v2.2.12...b5880e5), not between 2.2.10 (what we have now) and b5880e5.

Anyway, the import changes result from the change to GitHub's 2.2.10 rather than the update - check the individual commit diffs to see what I mean. The previous tarball was dirty - the build artifacts meant we didn't need to run the bootstrap before. Now we have to do it properly - I should've been explicit about that, sorry :)
(Apparently the tarballs are [supposed to include the autotool output](https://github.com/OCL-dev/ocl-icd/commit/fd90ac3ccdb30f5d8c1f4c6737acdb55c81b9777), but they don't!)
