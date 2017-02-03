From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.Boogie: init at rev 5e42f0d
Date: Fri, 03 Feb 2017 20:47:19 +0000
Message-ID: <22400.rc99419479@nixpkgs.nixlore.dev>
In-Reply-To: <22400.patch.3573f466ec9a@nixpkgs.nixlore.dev>
References: <22400@nixpkgs.nixlore.dev> <22400.patch.3573f466ec9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22400#discussion_r99419479
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -220,6 +220,37 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>  
>    # SOURCE PACKAGES
>  
> +  Boogie = buildDotnetPackage rec {
> +    baseName = "Boogie";

If this is not an official release then doesn't the [package naming section](https://nixos.org/nixpkgs/manual/#sec-package-naming) apply? I.e., the name should be "Boogie-unstable" and the version "2017-01-03". I don't know if this convention apply for dotNET packages, though.
