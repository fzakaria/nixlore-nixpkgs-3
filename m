From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: 2017-08-24 -> 2017-10-07
Date: Sat, 14 Oct 2017 10:03:13 +0000
Message-ID: <30272.rc144690847@nixpkgs.nixlore.dev>
In-Reply-To: <30272.patch.da5fc27ba4a8@nixpkgs.nixlore.dev>
References: <30272@nixpkgs.nixlore.dev> <30272.patch.da5fc27ba4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30272#discussion_r144690847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -1,32 +1,32 @@
> [...]
>  buildPythonPackage rec {
>    name = "arelle-${version}${lib.optionalString (!gui) "-headless"}";
> -  version = "2017-08-24";
> +  version = "2017-10-07";
>  
> -  disabled = !isPy3k;
> +  # Import semantics have changed in python 3.5. Upstream uses python 3.4.
> +  disabled = !isPy3k && (!pythonAtLeast "python35");

It stills tries to build for python 3.6 on my system. How about using `isPy34` instead?
