From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dafny: pin z3 and Boogie version
Date: Sat, 24 Oct 2020 20:37:15 +0000
Message-ID: <81608.rc511511917@nixpkgs.nixlore.dev>
In-Reply-To: <81608.rc507209079@nixpkgs.nixlore.dev>
References: <81608@nixpkgs.nixlore.dev> <81608.rc507209079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81608#discussion_r511511917
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -326,14 +326,14 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>  
>    Boogie = buildDotnetPackage rec {
>      baseName = "Boogie";
> -    version = "2019-06-20";
> -    name = "${baseName}-unstable-${version}";
> +    version = "2.4.1";
> +    name = "${baseName}-${version}";

well, baseName amounts to pname in dotnetPackages, but `name = "${baseName}-${version}";` is completely redundant with buildSotnetPackage indeed.
