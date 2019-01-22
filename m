From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 07:52:39 +0000
Message-ID: <54425.rc249670015@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249670015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  preCheck = ''
> +    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${lib.makeLibraryPath [ glib pango ]}"
> +
> +    # tests/test_api.py: UnicodeEncodeError: 'ascii' codec can't encode character '\xf6' in position 61: ordinal not in range(128)
> +    # tests/test_pdf.py: UnicodeEncodeError: 'ascii' codec can't encode characters in position 65-67: ordinal not in range(128)
> +    # tests/test_unicode.py: UnicodeEncodeError: 'ascii' codec can't encode character '\xf8' in position 10: ordinal not in range(128)
> +    # tests/test_layout/test_inline.py: AssertionError (assert 100.0 < 100.0)
> +    # Other tests just have an x in the output, xfailed

xfailed means they are expected to fail. No need to remove them.
