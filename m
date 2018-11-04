From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Sun, 04 Nov 2018 07:30:01 +0000
Message-ID: <49721.rc230578306@nixpkgs.nixlore.dev>
In-Reply-To: <49721.patch.32779c0d9724@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev> <49721.patch.32779c0d9724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#discussion_r230578306
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3740,6 +3748,10 @@ in {
>  
>    prompt_toolkit = callPackage ../development/python-modules/prompt_toolkit { };
>  
> +  # incompatible change from 1.x.x -> 2.x.x
> +  # required for jupyter packages (python 2.7 LTS)
> +  prompt_toolkit_1 = callPackage ../development/python-modules/prompt_toolkit/1.nix { };

Maybe we should always use this prompt toolkit with 2.7. That way we prevent possible collisions. I doubt packages require a newer version, but I may be wrong. We can keep it for a separate changeset.
