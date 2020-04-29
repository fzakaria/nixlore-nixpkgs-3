From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Wed, 29 Apr 2020 17:20:19 +0000
Message-ID: <86070.rc417482343@nixpkgs.nixlore.dev>
In-Reply-To: <86070.rc416828706@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.rc416828706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r417482343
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

Actually, I was trying to say one should _not_ add it there.

It looks like this was an old convention and all the packages on that line were added in 2015 or before.

After some more research on my side, I think I uncovered that recent packages aren't added to all-packages.nix at all:

- https://github.com/NixOS/nixpkgs-channels/commit/6d5fddac24b0ac9bf4ddd165883e7daea10bdeb0
- https://github.com/NixOS/nixpkgs-channels/commit/a05d11a95ae2e5e7fc6f92a7445259bc53d26a6a
- https://github.com/NixOS/nixpkgs-channels/commit/5de5d753bab7bac3e07003443e26766fde39b197
- https://github.com/NixOS/nixpkgs-channels/commit/183e706767f1983dcd16e9119740a6647e73a687

Should I just remove my changes in all-packages.nix and rename this merge request to:
`gitAndTools.gitin: init at 0.27.8` ?
