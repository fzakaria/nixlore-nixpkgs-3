From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: fix broken build
Date: Thu, 07 Mar 2019 16:31:48 +0000
Message-ID: <56995.rc263463341@nixpkgs.nixlore.dev>
In-Reply-To: <56995.patch.a59375340407@nixpkgs.nixlore.dev>
References: <56995@nixpkgs.nixlore.dev> <56995.patch.a59375340407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56995#discussion_r263463341
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -34,6 +34,14 @@ in stdenv.mkDerivation rec {
>      curl fribidi bluez libjpeg libpng
>    ];
>  
> +  # https://github.com/supertuxkart/stk-code/issues/3557#issuecomment-440794379
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/supertuxkart/stk-code/commit/3a3953f38c3555e87f3608d0291dbfccf34e9775.patch";
> +      sha256 = "04kyq3dgfrvai4favn759qh4f3i9fkcsbav0y6hbl6cx73658rfd";

According to the build log the hash should be:
```suggestion
      sha256 = "13mr5pwf45g7frpxzlxiyiq39qi3z9spd7l6gi8i3dr3li9wrb1k";
```
