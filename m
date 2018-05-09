From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Netperf love
Date: Wed, 09 May 2018 14:06:16 +0000
Message-ID: <40202.rc187051418@nixpkgs.nixlore.dev>
In-Reply-To: <40202.rc186935336@nixpkgs.nixlore.dev>
References: <40202@nixpkgs.nixlore.dev> <40202.rc186935336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40202#discussion_r187051418
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netperf/default.nix b/pkgs/applications/networking/netperf/default.nix
> @@ -1,21 +1,29 @@
> [...]
>      repo = "netperf";
> -    rev = name;
> -    sha256 = "034indn3hicwbvyzgw9f32bv2i7c5iv8b4a11imyn03pw97jzh10";
> +    rev = "c0a0d9f31f9940abf375a41b43a343cdbf87caab";
> +    sha256 = "0wfj9kkhar6jb5639f5wxpwsraxw4v9yzg71rsdidvj5fyncjjq2";
>    };
>  
> +  buildInputs = [ glibc libsmbios ];

gotcha. I see a bunch of other nix files that take glibc would it be appropriate to go and try removing them in a separate PR?
