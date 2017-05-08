From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: check if multiple versions of a package in a closure
Date: Mon, 08 May 2017 20:04:07 +0000
Message-ID: <25506.rc115339676@nixpkgs.nixlore.dev>
In-Reply-To: <25506.patch.d67f5011ac29@nixpkgs.nixlore.dev>
References: <25506@nixpkgs.nixlore.dev> <25506.patch.d67f5011ac29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25506#discussion_r115339676
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -88,6 +123,9 @@ in {
>  
>    vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { pythonPackages = self; };
>  
> +#   unique = assertUniqueNames [ self.django_1_6.name self.django_1_8.name self.numpy.name ];
> +  unique = assertUniquePythonPackages [ self.django_1_6 self.django_1_8 self.numpy ];
> +

@garbas this is what you meant, right? This we could now implement in the builder.
