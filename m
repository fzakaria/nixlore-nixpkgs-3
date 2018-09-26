From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 14:01:53 +0000
Message-ID: <47378.rc220575265@nixpkgs.nixlore.dev>
In-Reply-To: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220575265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18786,6 +18786,13 @@ with pkgs;
>  
>    sublime3-dev = sublime3Packages.sublime3-dev;
>  
> +  sublimeMergePackages = recurseIntoAttrs (callPackage ../development/tools/sublime-merge/packages.nix { });
> +
> +  sublimeMerge = sublimeMergePackages.sublimeMerge;

You can do `inherit (sublimeMergePackages) sublimeMerge sublimeMerge-dev;`
