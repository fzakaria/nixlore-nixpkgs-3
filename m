From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: python2 -> python3
Date: Mon, 11 Nov 2019 13:39:14 +0000
Message-ID: <72813.rc344714438@nixpkgs.nixlore.dev>
In-Reply-To: <72813.patch.11d37bca8e6a@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev> <72813.patch.11d37bca8e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813#discussion_r344714438
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23817,8 +23817,10 @@ in
>    fped = callPackage ../applications/science/electronics/fped { };
>  
>    kicad = callPackage ../applications/science/electronics/kicad {
> -    wxGTK = wxGTK30;
> -    boost = boost160;
> +    wxGTK = wxGTK30.override { withGtk2 = false; };

If #73145 gets merged before this, the override part of this can be removed.
