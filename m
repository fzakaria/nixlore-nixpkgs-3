From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dafny; fixup Boogie
Date: Mon, 06 Feb 2017 22:11:45 +0000
Message-ID: <22507.rc99698083@nixpkgs.nixlore.dev>
In-Reply-To: <22507.patch.aeaf893e5733@nixpkgs.nixlore.dev>
References: <22507@nixpkgs.nixlore.dev> <22507.patch.aeaf893e5733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22507#discussion_r99698083
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -221,8 +221,9 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>    # SOURCE PACKAGES
>  
>    Boogie = buildDotnetPackage rec {
> -    baseName = "Boogie-unstable";
> +    baseName = "Boogie";
>      version = "2017-01-03";
> +    name = "${baseName}-unstable-${version}";

Looks good to me 👍
