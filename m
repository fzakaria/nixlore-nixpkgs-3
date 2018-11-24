From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 04:27:20 +0000
Message-ID: <50951.rc236032042@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.440f19a36fee@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.440f19a36fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236032042
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snug/default.nix b/pkgs/development/python-modules/snug/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # We just strip those.
> +  prePatch = ''
> +    sed -i 's/[\d128-\d255]//g' MANIFEST.in
> +    sed -i 's/[\d128-\d255]//g' README.rst
> +  '';
> +
> +  meta = with lib; {
> +    description = "tiny toolkit for writing reusable interactions with web APIs";

```suggestion
    description = "Tiny toolkit for writing reusable interactions with web APIs";
```
https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
