From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thinkfan: 0.9.3 -> 1.0.2 (replaces #55895)
Date: Tue, 24 Sep 2019 20:25:53 +0000
Message-ID: <69375.rc327817527@nixpkgs.nixlore.dev>
In-Reply-To: <69375.patch.e00ce8c983c7@nixpkgs.nixlore.dev>
References: <69375@nixpkgs.nixlore.dev> <69375.patch.e00ce8c983c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69375#discussion_r327817527
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thinkfan/default.nix b/pkgs/tools/system/thinkfan/default.nix
> @@ -1,18 +1,27 @@
> [...]
> +    owner = "vmatare";
> +    repo = "thinkfan";
> +    rev = version;
> +    sha256 = "107vw0962hrwva3wra9n3hxlbfzg82ldc10qssv3dspja88g8psr";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  configureFlags = [

```configureFlags``` should be ```cmakeFlags```.
