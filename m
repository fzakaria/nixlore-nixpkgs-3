From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 15:01:35 +0000
Message-ID: <44086.rc244168776@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc242618132@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc242618132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244168776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +      ### Patches
> +
> +      # Remove pytest command arguments for pytest_xdist, which is broken in nixpkgs
> +      sed -i 's/ -n auto//' $srcDir/setup.cfg
> +
> +      # Skip failing test (see Paperless pull request 450)
> +      sed -i '1s/^/import pytest\n/; /def test_get_text_3_png/i \
> +          @pytest.mark.skip' $srcDir/paperless_tesseract/tests/test_date.py

You will really need to use `postPatch` if my suggestion above (applying the patch using `fetchpatch`) is followed.
