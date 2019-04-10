From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] repology: fix homepage for a few packages - nothing else
Date: Wed, 10 Apr 2019 14:33:59 +0000
Message-ID: <59265.rc273993635@nixpkgs.nixlore.dev>
In-Reply-To: <59265.rc273986238@nixpkgs.nixlore.dev>
References: <59265@nixpkgs.nixlore.dev> <59265.rc273986238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59265#discussion_r273993635
X-GitHub-Login: matthiasbeyer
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

Not even that, there are new dependencies imported in `krename`. I would split that out and explain why in the commit message.

For the "update homepage" parts of the patchset, I'd approve... but merging stuff with the wrong commit message is a no-no for me.

:smile:
