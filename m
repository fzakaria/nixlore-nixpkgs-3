From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prevo: init at 0.2
Date: Wed, 07 Oct 2020 06:50:04 +0000
Message-ID: <85040.rc500775007@nixpkgs.nixlore.dev>
In-Reply-To: <85040.rc500730757@nixpkgs.nixlore.dev>
References: <85040@nixpkgs.nixlore.dev> <85040.rc500730757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85040#discussion_r500775007
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21163,6 +21163,10 @@ in
>      jre = openjdk11;
>    };
>  
> +  prevo = callPackage ../applications/misc/prevo { };
> +  prevo-data = callPackage ../applications/misc/prevo/data.nix { };
> +  prevo-tools = callPackage ../applications/misc/prevo/tools.nix { };

`prevo-tools` provides just the programs, without the data.

A user could want to use the `prevodb` executable to produce their own pre-processed data set, e.g. from a source data version not available in Nixpkgs. If so, they might not want to install the pre-processed data included in Nixpkgs.

A user could want to use the `prevo` executable to access pre-processed data they themselves produced as above, or that they got from a different source than Nixpkgs. If so, they might not want to install the pre-processed data included in Nixpkgs.

I therefore thought, it'd be a good idea to offer `prevo-tools` as a package of its own, providing only the programs without the data. Please let me know if this is at odds with Nixpkgs' intended structure.
