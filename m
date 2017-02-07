From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dafny; fixup Boogie
Date: Tue, 07 Feb 2017 08:59:44 +0000
Message-ID: <22507.rc99771948@nixpkgs.nixlore.dev>
In-Reply-To: <22507.patch.aeaf893e5733@nixpkgs.nixlore.dev>
References: <22507@nixpkgs.nixlore.dev> <22507.patch.aeaf893e5733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22507#discussion_r99771948
X-GitHub-Login: pSub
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

Nitpick: You don't need quotes around Urls.
