From: "mikoim" <mikoim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inconsolata: 1.010 -> inherit google-fonts
Date: Thu, 23 Nov 2017 11:21:10 +0000
Message-ID: <31960.rc152776212@nixpkgs.nixlore.dev>
In-Reply-To: <31960.rc152763265@nixpkgs.nixlore.dev>
References: <31960@nixpkgs.nixlore.dev> <31960.rc152763265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31960#discussion_r152776212
X-GitHub-Login: mikoim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inconsolata/default.nix b/pkgs/data/fonts/inconsolata/default.nix
> @@ -1,20 +1,28 @@
> [...]
>  
> -  url = "http://www.levien.com/type/myfonts/Inconsolata.otf";
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "fonts";
> +    rev = "4c3e95c802f8f12b78869ff50d552014de63f9c1";
> +    sha256 = "1ndmsf4c0k36dakmps0vr7hhg5ss8m7ywja7v55xdrinvli58v2f";
> +  };

Oh, I missed it. I think that it's nice to have the individual package regarding backward compatibility and package size. (`google-fonts` is bigger than the individual package.) If it's complicated to maintain an individual package, there is another method that split `google-fonts` into multiple packages (e.g., google-fonts: install all fonts, google-fonts-foobar: install foobar font only).

To be honest, I don't know whatever method is optimal.
