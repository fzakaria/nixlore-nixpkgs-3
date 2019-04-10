From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] repology: fix homepage for a few packages - nothing else
Date: Wed, 10 Apr 2019 14:49:31 +0000
Message-ID: <59265.rc274001660@nixpkgs.nixlore.dev>
In-Reply-To: <59265.rc273986238@nixpkgs.nixlore.dev>
References: <59265@nixpkgs.nixlore.dev> <59265.rc273986238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59265#discussion_r274001660
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/krename/default.nix b/pkgs/applications/misc/krename/default.nix
> @@ -17,15 +17,17 @@ in mkDerivation rec {
> [...]
>    };
>  
> +  buildInputs = [ taglib exiv2 podofo ];
> +
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
> +
> +  propagatedBuildInputs = [ kconfig kcrash kinit kjsembed ];
> +

Moving a few lines up before the meta tag doesn't change anything in terms of input (and hence output). But fair enough, I have amended the commit to mention the minor style changes.
