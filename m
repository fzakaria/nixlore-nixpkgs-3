From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: 2017-08-24 -> 2017-10-07
Date: Mon, 16 Oct 2017 08:03:18 +0000
Message-ID: <30272.rc144777446@nixpkgs.nixlore.dev>
In-Reply-To: <30272.rc144690847@nixpkgs.nixlore.dev>
References: <30272@nixpkgs.nixlore.dev> <30272.rc144690847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30272#discussion_r144777446
X-GitHub-Login: roberth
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

Thank you. I should have thought a bit more deeply about all those negations... I'm going for `isPy34` instead. I didn't like `pythonAtLeast` anyway.
