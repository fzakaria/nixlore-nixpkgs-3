From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Wed, 10 Jul 2019 08:27:46 +0000
Message-ID: <64551.rc301942684@nixpkgs.nixlore.dev>
In-Reply-To: <64551.rc301912151@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev> <64551.rc301912151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#discussion_r301942684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
> @@ -1,38 +1,53 @@
> [...]
> +    sha256 = "0yigcxwmx5cczipf2mpmy2gq1dnl0635yjvjq86ay47j1j5fd2gc";
>    };
>  
> +  # force pyproj to use ${pkgs.proj}
> +  patches = [
> +    (substituteAll {
> +      src = ./001.proj.patch;
> +      proj = proj;

oh, right, i guess it was implicitly inheriting it, but it would be best incase there ever is a pythonPackages.proj :)
