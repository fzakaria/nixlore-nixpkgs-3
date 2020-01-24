From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glances: fix darwin build
Date: Fri, 24 Jan 2020 11:32:11 +0000
Message-ID: <78404.rc370590370@nixpkgs.nixlore.dev>
In-Reply-To: <78404.rc370565339@nixpkgs.nixlore.dev>
References: <78404@nixpkgs.nixlore.dev> <78404.rc370565339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78404#discussion_r370590370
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

I'm sorry, I didn't realize `nixpkgs-review` runs build in a sandbox. 2.7 build succeeded there only because it was already built without sandbox during my testing.

On Darwin with sandbox all builds (2.7, 3.7, 3.8) fail in the same way, even if I add `psutil` to `checkInputs`. Do you happen to know if sandbox on Darwin is reliable and endorsed? Should I dig deeper to make these builds work there?
