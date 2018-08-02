From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Thu, 02 Aug 2018 12:50:47 +0000
Message-ID: <43720.rc207213165@nixpkgs.nixlore.dev>
In-Reply-To: <43720.rc206699234@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev> <43720.rc206699234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#discussion_r207213165
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    numpy
> +    scipy
> +    scikitimage
> +    opencv3
> +    six
> +  ];
> +
> +  # disable tests due to python 3 segmentation fault

> The current imgaug.tar.gz does not bundle any tests in the source archive so there are no tests to run anyway.

If I understand it correctly, there are tests but not in the tarball. The comment could read something like `No tests in PyPI tarball`.
The segfault likely happens because the tests are missing.
