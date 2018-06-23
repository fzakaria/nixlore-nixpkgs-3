From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode: add xcodeVer to system
Date: Sat, 23 Jun 2018 16:08:52 +0000
Message-ID: <42399.rc197616183@nixpkgs.nixlore.dev>
In-Reply-To: <42399.patch.9b0b31d98132@nixpkgs.nixlore.dev>
References: <42399@nixpkgs.nixlore.dev> <42399.patch.9b0b31d98132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42399#discussion_r197616183
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -40,11 +40,11 @@ let requireXcode = version: sha256:
> [...]
>    xcode_8_1 = requireXcode "8.1" "18xjvfipwzia66gm3r9p770xdd4r375vak7chw5vgqnv9yyjiq2n";
>    xcode_8_2 = requireXcode "8.2" "13nd1zsfqcp9hwp15hndr0rsbb8rgprrz7zr2ablj4697qca06m2";
>    xcode_9_1 = requireXcode "9.1" "0ab1403wy84ys3yn26fj78cazhpnslmh3nzzp1wxib3mr1afjvic";
>    xcode_9_2 = requireXcode "9.2" "1bgfgdp266cbbqf2axcflz92frzvhi0qw0jdkcw6r85kdpc8dj4c";
>    xcode_9_4 = requireXcode "9.4" "6731381785075602a52489f7ea47ece8f6daf225007ba3ffae1fd59b1c0b5f01";
> -  xcode = xcode_9_4;
> -}
> +  xcode = self."xcode_${lib.replaceStrings ["."] ["_"] (if hostPlatform.useiOSPrebuilt then hostPlatform.xcodeVer else "9.4")}";

This breaks when evaluating stdenv/cross/default.nix. You cannot rely on hostPlatform there - we need to use crossSystem. /cc @Ericson2314
