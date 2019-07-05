From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 00:34:32 +0000
Message-ID: <64319.rc300513505@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.81b20cc2d701@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.81b20cc2d701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300513505
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23051,6 +23051,8 @@ in
>  
>    ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
>  
> +  cling = callPackage ../applications/science/misc/root/cling.nix { };

Is the `### SCIENCE / MISC` section of `all-packages.nix` and the `pkgs/applications/science/misc` directory the right place for cling?

And even if so, does it belong in the `root` subdirectory? https://github.com/NixOS/nixpkgs/issues/29661#issue-259735075 says something about packaging cling independently of the root framework.
