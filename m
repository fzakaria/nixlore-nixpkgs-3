From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.rasterio: 1.0.22 -> 1.0.23
Date: Thu, 23 May 2019 12:00:07 +0000
Message-ID: <61915.rc286907265@nixpkgs.nixlore.dev>
In-Reply-To: <61915.patch.19accad91956@nixpkgs.nixlore.dev>
References: <61915@nixpkgs.nixlore.dev> <61915.patch.19accad91956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61915#discussion_r286907265
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -1,22 +1,22 @@
> [...]
>      repo = "rasterio";
>      rev = version;
> -    sha256 = "1gx48qjiahlwflmjlkndp3ricd03jmzfx7i9ffgq7a2i6gcm36zp";
> +    sha256 = "1xypc86prwkv6ypy87g6r1p5y6d6c51vfxd3z6hjd1hv2ks7zjs1";
>    };
>  
> -  checkInputs = [ boto3 pytest pytestcov packaging hypothesis ];
> +  checkInputs = [ boto3 pytest pytestcov packaging hypothesis ] ++ lib.optional (!isPy3k) [ mock ];

`lib.optional` second argument is a single element, I think you meant `optionals` here
```suggestion
  checkInputs = [ boto3 pytest pytestcov packaging hypothesis ] ++ lib.optionals (!isPy3k) [ mock ];
```
