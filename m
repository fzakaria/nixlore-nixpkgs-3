From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-git: init at 20180602
Date: Tue, 28 Aug 2018 19:51:23 +0000
Message-ID: <45716.rc213449432@nixpkgs.nixlore.dev>
In-Reply-To: <45716.patch.1b0263de2a6e@nixpkgs.nixlore.dev>
References: <45716@nixpkgs.nixlore.dev> <45716.patch.1b0263de2a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45716#discussion_r213449432
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15941,6 +15941,10 @@ with pkgs;
>      patches = config.dwm.patches or [];
>    };
>  
> +  dwm-git = callPackage ../applications/window-managers/dwm/git.nix {
> +    patches = config.dwm.patches or [];

Can you also add?

```nix
conf = config.dwm.conf or [];
```

There might a program called `conf` in future.
