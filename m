From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Tifffile
Date: Sun, 22 Dec 2019 08:01:52 +0000
Message-ID: <76148.rc360688757@nixpkgs.nixlore.dev>
In-Reply-To: <76148.patch.ba31a6835df4@nixpkgs.nixlore.dev>
References: <76148@nixpkgs.nixlore.dev> <76148.patch.ba31a6835df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76148#discussion_r360688757
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -23,11 +24,12 @@ buildPythonPackage rec {
>    '';
>  
>    propagatedBuildInputs = [ numpy ]
> -    ++ lib.optional isPy27 [ futures enum34 pathlib ];
> +    ++ lib.optional isPy27 [ futures enum34 pathlib ]
> +    ++ lib.optional isPy3k [ imagecodecs-lite ];

Why is `imagecodecs-lite` only needed for py3k?
