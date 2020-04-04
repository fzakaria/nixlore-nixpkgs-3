From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: init at 1.3.0
Date: Sat, 04 Apr 2020 15:20:01 +0000
Message-ID: <83537.rc403481578@nixpkgs.nixlore.dev>
In-Reply-To: <83537.rc403471387@nixpkgs.nixlore.dev>
References: <83537@nixpkgs.nixlore.dev> <83537.rc403471387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83537#discussion_r403481578
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/line-awesome/default.nix b/pkgs/data/fonts/line-awesome/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  url = "https://maxst.icons8.com/vue-static/landings/line-awesome/line-awesome/${version}/line-awesome-${version}.zip";
> +
> +  hash = "sha256:0shxzjpxvicl5l39iqa89r7qry0kxwin3fkya5cgx484h6g300bi";
> +
> +  postFetch = ''
> +    mkdir -p $out/share/fonts
> +    unzip -j $downloadedFile ${version}/fonts/\*.ttf -d $out/share/fonts/truetype

Thanks for reviewing!

Hm. I modeled the PR after #78409 and other fonts do the same thing, e.g. [yanone-kaffeesatz](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/yanone-kaffeesatz/default.nix) or [ubuntu-fonts](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/ubuntu-font-family/default.nix). But that doesn't mean it's correct :thinking: 

I think this overrides the `postFetch` defined by [`fetchzip`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix), which is where the unpacking takes place. So it has to be done manually. But I concur, it's weird.
