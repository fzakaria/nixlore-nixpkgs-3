From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jsbeautifier: 1.8.9 -> 1.9.1
Date: Thu, 04 Apr 2019 20:06:34 +0000
Message-ID: <58632.rc272347245@nixpkgs.nixlore.dev>
In-Reply-To: <58632.patch.72c24b18e97f@nixpkgs.nixlore.dev>
References: <58632@nixpkgs.nixlore.dev> <58632.patch.72c24b18e97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58632#discussion_r272347245
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
> @@ -1,18 +1,28 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/beautify-web/js-beautify/commit/78e35a11cbb805fc044241d6465800ee2bd57ebc.patch";
> +      sha256 = "1ah7nshk96yljy37i20v4fga834dix9cdbhkdc3flfm4904n4523";
> +    })
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace $patches --replace "/python/" "/"

`patchFlags = [ "-p2" ]` instead of this might work
