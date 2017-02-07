From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dafny; fixup Boogie
Date: Tue, 07 Feb 2017 09:15:04 +0000
Message-ID: <22507.rc99774655@nixpkgs.nixlore.dev>
In-Reply-To: <22507.rc99771948@nixpkgs.nixlore.dev>
References: <22507@nixpkgs.nixlore.dev> <22507.rc99771948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22507#discussion_r99774655
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -251,6 +252,50 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
> [...]
> +      done
> +      # We generate our own executable scripts
> +      rm -f $out/lib/dotnet/${baseName}/dafny{,-server}
> +    '';
> +
> +    meta = {
> +      description = "A programming language with built-in specification constructs.";
> +      homepage = "http://research.microsoft.com/dafny";

Unless it is a merge-blocking issue for you, I am going to leave this as-is. There is nothing saying that urls should not be quoted in the CONTRIBUTING.md. And nothing in the nix manual about urls as language values, only paths.
