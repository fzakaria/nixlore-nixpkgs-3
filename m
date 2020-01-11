From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.caldav: unbreak now that xandikos is packaged, touchups
Date: Sat, 11 Jan 2020 10:17:11 +0000
Message-ID: <77493.rc365512792@nixpkgs.nixlore.dev>
In-Reply-To: <77493.patch.0b26523b0735@nixpkgs.nixlore.dev>
References: <77493@nixpkgs.nixlore.dev> <77493.patch.0b26523b0735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77493#discussion_r365512792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6837,6 +6837,9 @@ in {
>  
>    pony = callPackage ../development/python-modules/pony { };
>  
> +  xandikos = disabledIf (!isPy3k) (toPythonModule (pkgs.xandikos.override {
> +    python3Packages = self;
> +  }));

feel like moving xandikos into python-modules and then doing toPythonApplication for the all-packages export would be more appropriate
