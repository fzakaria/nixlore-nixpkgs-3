From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glances: fix darwin build
Date: Fri, 24 Jan 2020 11:54:47 +0000
Message-ID: <78404.rc370598293@nixpkgs.nixlore.dev>
In-Reply-To: <78404.rc370565339@nixpkgs.nixlore.dev>
References: <78404@nixpkgs.nixlore.dev> <78404.rc370565339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78404#discussion_r370598293
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glances/default.nix b/pkgs/development/python-modules/glances/default.nix
> @@ -20,19 +20,38 @@ buildPythonPackage rec {
> [...]
> +  # scripts a workaround below is still required.
> +  # Relevant: https://github.com/NixOS/nixpkgs/issues/24693
> +  makeWrapperArgs = lib.optional stdenv.isDarwin [
> +    "--set" "DYLD_FRAMEWORK_PATH" "/System/Library/Frameworks"
> +  ];
>  
>    doCheck = true;
>    checkInputs = [ unittest2 ];

[OfBorg built packages on Darwin](https://logs.nix.ci/?attempt_id=147d1f8c-1a83-4e19-9751-925ea7d778b2&key=nixos%2Fnixpkgs.78404) just fine, so I'm guessing these failures have something to do with my env.
