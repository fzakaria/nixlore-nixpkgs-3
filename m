From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Thu, 14 Mar 2019 01:49:17 +0000
Message-ID: <57452.rc265394843@nixpkgs.nixlore.dev>
In-Reply-To: <57452.patch.9ba406ff1c5f@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev> <57452.patch.9ba406ff1c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#discussion_r265394843
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -55,6 +86,16 @@ stdenv.mkDerivation rec {
>    # this breaks other applications in kicad
>    dontWrapGApps = true;
>  
> +  postInstall = ''
> +    lndir -silent ${i18n}/share $out/share
> +  '' + optionalString enablelibs ''
> +    lndir -silent ${symbols}/share $out/share

This is not easily overridable. Consider doing something like
```nix
{
  symbols = mkLib "symbols" "1rjh2pjcrc3bhcgyyskj5pssm7vffrjk0ymwr70fb7sjpmk96yjk" {};
  postInstall = ''
    # ...
    lndir -silent $symbols/share $out/share
    # ...
  '';
}
```

Then you will be able to override symbols using `overrideAttrs`.
