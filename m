From: "jonoabroad" <jonoabroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 02:50:49 +0000
Message-ID: <47378.rc220413260@nixpkgs.nixlore.dev>
In-Reply-To: <47378.rc220402655@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.rc220402655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220413260
X-GitHub-Login: jonoabroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18806,6 +18806,10 @@ with pkgs;
>      pythonBindings = true;
>    });
>  
> +  sublimeMergePackages = recurseIntoAttrs (callPackage ../development/tools/sublime-merge/packages.nix { });
> +
> +  sublimeMerge = sublimeMergePackages.sublimeMerge;

fixing other comments, I'll explain this one though - this is a copy of the sublime text 3 package with as minimal changes as necessary to get it working.
