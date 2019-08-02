From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for Pluto, soundcards, and optionally USRP
Date: Fri, 02 Aug 2019 12:02:10 +0000
Message-ID: <65671.rc310100372@nixpkgs.nixlore.dev>
In-Reply-To: <65671.patch.1f0253997cd5@nixpkgs.nixlore.dev>
References: <65671@nixpkgs.nixlore.dev> <65671.patch.1f0253997cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65671#discussion_r310100372
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/urh/default.nix b/pkgs/applications/radio/urh/default.nix
> @@ -12,14 +13,15 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "1jrrj9c4ddm37m8j0g693xjimpnlvx7lan5kxish5p14xpwdak35";
>    };
>  
> -  buildInputs = [ hackrf rtl-sdr airspy limesuite ];
> +  buildInputs = [ hackrf rtl-sdr airspy limesuite libiio ]
> +    ++ lib.optional USRPSupport uhd;

Nitpick: An additional empty line increases readability in that case:
```suggestion
    ++ lib.optional USRPSupport uhd;
    
```
