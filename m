From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] solaar: add unreleased but supported master branch version
Date: Mon, 23 Jul 2018 02:15:58 +0000
Message-ID: <43991.rc204268417@nixpkgs.nixlore.dev>
In-Reply-To: <43991.patch.82c004063d4f@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev> <43991.patch.82c004063d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991#discussion_r204268417
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar-master/default.nix b/pkgs/applications/misc/solaar-master/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "master";
> +    sha256 = "0zy5vmjzdybnjf0mpp8rny11sc43gmm8172svsm9s51h7x0v83y3";
> +  };
> +
> +  propagatedBuildInputs = [python34Packages.pygobject3 python34Packages.pyudev gobjectIntrospection gtk3];
> +  postInstall = ''
> +    wrapProgram "$out/bin/solaar" \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \

`--set PYTHONPATH` typically has preference, since otherwise you may break your application if you have some `PYTHONPATH` set.
