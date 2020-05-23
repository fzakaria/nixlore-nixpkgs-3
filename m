From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Sat, 23 May 2020 14:49:34 +0000
Message-ID: <86070.rc429552415@nixpkgs.nixlore.dev>
In-Reply-To: <86070.rc416828706@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.rc416828706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r429552415
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3687,6 +3687,8 @@ in
>  
>    gitfs = callPackage ../tools/filesystems/gitfs { };
>  
> +  gitin = callPackage gitAndTools.gitin;

I would say go for 3, since that seems to be current practice for new packages - we can always add it to `all-packages.nix` later if that feels necessary. It will still appear in searches, so we're not losing much discoverability either. Does that make sense?
