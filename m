From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] culmus: add .otf, .pfa and .afm files
Date: Thu, 10 Jan 2019 12:15:49 +0000
Message-ID: <53638.rc246736912@nixpkgs.nixlore.dev>
In-Reply-To: <53638.patch.b3b769429d56@nixpkgs.nixlore.dev>
References: <53638@nixpkgs.nixlore.dev> <53638.patch.b3b769429d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53638#discussion_r246736912
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/culmus/default.nix b/pkgs/data/fonts/culmus/default.nix
> @@ -3,17 +3,24 @@
> [...]
> +    cp -v *.otf $out/share/fonts/truetype/
> +    cp -v fonts.scale-ttf $out/share/fonts/truetype/fonts.scale
> +    mkdir -p $out/etc/fonts/conf.d
> +    cp -v culmus.conf $out/etc/fonts/conf.d/39-culmus.conf
>    '';
>  
> -  sha256 = "1jxg2wf4kwasp5cia00nki2lrcdnhsyh4yy7d05l0a9bim5hq2lr";
> +  sha256 = "1lvwv15lpk4cqarh2ncl83c43fmqxnzqaqzfm251zkx6svi1l0is";

Something strange is going on here with the hash. It already changed during the last update: https://github.com/NixOS/nixpkgs/pull/50759
