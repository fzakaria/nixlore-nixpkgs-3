From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 16 Jul 2020 01:11:10 +0000
Message-ID: <73389.rc455451693@nixpkgs.nixlore.dev>
In-Reply-To: <73389.rc455451528@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev> <73389.rc455451528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389#discussion_r455451693
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -834,6 +834,10 @@ in {
>  
>    outcome = callPackage ../development/python-modules/outcome {};
>  
> +  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {
> +    inherit (pkgs) libxml2Python;

however, it looks like it takes the propagated build inputs from the `libxml2.dev` derivation, so it might be okay. Just not sure how libxml2 is used in this package
