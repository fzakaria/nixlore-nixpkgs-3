From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pistol: 0.0.5 -> 0.1.1
Date: Sat, 18 Apr 2020 13:54:40 +0000
Message-ID: <85452.rc410701191@nixpkgs.nixlore.dev>
In-Reply-To: <85452.patch.63dde7f8b066@nixpkgs.nixlore.dev>
References: <85452@nixpkgs.nixlore.dev> <85452.patch.63dde7f8b066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85452#discussion_r410701191
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pistol/default.nix b/pkgs/tools/misc/pistol/default.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1zxvpmy6c26dhg5wpk5cgaqipw5372crkhm1vaghm8jkiw7sjwvw";
> +    sha256 = "0za0l2dhgwfwgyjclajbm97by5a8w7q1mcq9czghxag19nfpgwf7";
>    };
>  
> -  modSha256 = "13yxcfd29ziprjsjl2ji7w5i2506hwwl3y0ycaphj2wlcd75rdxs";
> +  modSha256 = "0r062nka72ah2nb2gf8dfrrj4sxadkykcqjzkp4c9vwk93mhw41k";

would you mind adding the following?
```
  buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];
```
