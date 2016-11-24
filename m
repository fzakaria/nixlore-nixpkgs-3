From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: Fix to contain libbe
Date: Thu, 24 Nov 2016 10:26:30 +0000
Message-ID: <20517.rc89470245@nixpkgs.nixlore.dev>
In-Reply-To: <20517.patch.3d9f145d34ed@nixpkgs.nixlore.dev>
References: <20517@nixpkgs.nixlore.dev> <20517.patch.3d9f145d34ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20517#discussion_r89470245
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -498,6 +498,10 @@ in
>  
>    bonnie = callPackage ../tools/filesystems/bonnie { };
>  
> +  bugseverywhere = callPackage ../applications/version-management/bugseverywhere {
> +    pythonPackages = python2Packages;

put python2Packages as function parameter instead.
