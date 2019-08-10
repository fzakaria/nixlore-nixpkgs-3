From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vistafonts-cht: init
Date: Sat, 10 Aug 2019 16:10:48 +0000
Message-ID: <66437.rc312707896@nixpkgs.nixlore.dev>
In-Reply-To: <66437.patch.90fcd8e7a948@nixpkgs.nixlore.dev>
References: <66437@nixpkgs.nixlore.dev> <66437.patch.90fcd8e7a948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66437#discussion_r312707896
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vista-fonts-cht/default.nix b/pkgs/data/fonts/vista-fonts-cht/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/etc/fonts/conf.d
> +    substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msjhenghei.conf \
> +      --subst-var-by fontname "Microsoft JhengHei"
> +  '';
> +
> +  sha256 = "00v5h8gjm6pby8lbvm03sn29302am91vx93gyv8i72id63mbmy2j";
> +
> +  meta = {

It is usual to use `with lib;` here to avoid having to specify lib everywhere in the meta
