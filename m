From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Thu, 21 May 2020 12:21:59 +0000
Message-ID: <86070.rc428618364@nixpkgs.nixlore.dev>
In-Reply-To: <86070.rc416828706@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.rc416828706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r428618364
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3687,6 +3687,8 @@ in
>  
>    gitfs = callPackage ../tools/filesystems/gitfs { };
>  
> +  gitin = callPackage gitAndTools.gitin;

@doronbehar should I go for

1. `gitin = gitAndTools.gitin;` (current version)
1. `inherit (gitAndTools) git ... gitin`
1. don't add it to `all-packages.nix` and have it only usable with the full name : `gitAndTools.gitin`

I think it should be option 1. or 3.

I was trying to say in this comment : https://github.com/NixOS/nixpkgs/pull/86070#discussion_r416857739, that 2. should be avoided since :
- it makes diffs harder
- recent gitAndTools packages have not been added here
