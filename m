From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpeff: 4.3q -> 4.3t
Date: Wed, 09 Jan 2019 10:09:36 +0000
Message-ID: <53677.rc246323886@nixpkgs.nixlore.dev>
In-Reply-To: <53677.patch.75dd587793fb@nixpkgs.nixlore.dev>
References: <53677@nixpkgs.nixlore.dev> <53677.patch.75dd587793fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53677#discussion_r246323886
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/snpeff/default.nix b/pkgs/applications/science/biology/snpeff/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "snpeff-${version}";
> -  version = "4.3q";
> +  version = "4.3t";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/snpeff/snpEff_v4_3q_core.zip";
> -    sha256 = "0sxz8zy8wrzcy01hyb1cirwbxqyjw30a2x3q6p4l7zmw2szi7mn1";
> +    url = "mirror://sourceforge/project/snpeff/snpEff_v4_3t_core.zip";

This would enable the auto updater to bump the version next time:
```suggestion
    url = "mirror://sourceforge/project/snpeff/snpEff_${builtins.replaceStrings [ "." ] [ "_" ] $version}_core.zip";
```
