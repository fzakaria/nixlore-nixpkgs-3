From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2015-11-18 -> 2016-08-30
Date: Sat, 17 Sep 2016 02:51:50 +0000
Message-ID: <18499.rc79274687@nixpkgs.nixlore.dev>
In-Reply-To: <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
References: <18499@nixpkgs.nixlore.dev> <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18499#discussion_r79274687
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -18,10 +20,6 @@ stdenv.mkDerivation rec {
>      chmod -x $dest/*.ttf
>    '';
>  
> -  outputHashAlgo = "sha256";
> -  outputHashMode = "recursive";
> -  outputHash = "0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca";

@rycee

I applied your second patch and rebuilt, but got this:

```
output path ‘/nix/store/5i6a1069pwhm1jhkh9p4hw9hm6jwp4rn-google-fonts-2016-08-30’ has r:sha256 hash ‘0wh1pq5i87v6nqq8q8m5chrlfd7rfnp21miklsilbdl429jci76z’ when ‘1dj3z9l3bcvs7hbpvmd1lppwzxsbfg9lilvkmn5h5wxfmragywpy’ was expected
```

I got exactly the same result with the first patch.
