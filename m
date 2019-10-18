From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.carto: init at 1.2.0
Date: Fri, 18 Oct 2019 19:46:34 +0000
Message-ID: <70226.rc336649899@nixpkgs.nixlore.dev>
In-Reply-To: <70226.patch.eb4c23cba9a1@nixpkgs.nixlore.dev>
References: <70226@nixpkgs.nixlore.dev> <70226.patch.eb4c23cba9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70226#discussion_r336649899
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -116,4 +116,6 @@ nodePackages // {
>    thelounge = nodePackages.thelounge.override {
>      buildInputs = [ nodePackages.node-pre-gyp ];
>    };
> +
> +  three = nodePackages."three-0.108.0".override {};

You could probably apply a patch fixing the issue instead of pinning:
```
three = nodePackages.three.overrideAttrs(old: {
  patches = [ (fetchpatch {url="https://something.com/patch", sha256 = "....";}) ];
})
```
