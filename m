From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaarli: add material theme package
Date: Mon, 06 Feb 2017 17:02:13 +0000
Message-ID: <22492.rc99632720@nixpkgs.nixlore.dev>
In-Reply-To: <22492.rc99573195@nixpkgs.nixlore.dev>
References: <22492@nixpkgs.nixlore.dev> <22492.rc99573195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22492#discussion_r99632720
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/shaarli/material-theme.nix b/pkgs/servers/web-apps/shaarli/material-theme.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "0ivq35183r5vyzvf47sgxwdxllmvhd5w9w75xgyp3kbw2na4yrmr";
> +  };
> +
> +  patchPhase = ''
> +    for f in material/*.html
> +    do
> +      substituteInPlace $f \
> +        --replace '.min.css"' '.min.css#"' \

With the `#`, the template engine used by Shaarli doesn't construct an absolute URL to the resource. Obviously nginx doesn't serve `http://your.domain/nix/store/…/`, so without the `#` the CSS and JS files don't get loaded.
