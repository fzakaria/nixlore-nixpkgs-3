From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: expose Electron channels separately from Phoenix
Date: Mon, 28 Dec 2026 17:38:32 +0000
Message-ID: <608133.rc5076903459@nixpkgs.nixlore.dev>
In-Reply-To: <608133.patch.89e6632fe938@nixpkgs.nixlore.dev>
References: <608133@nixpkgs.nixlore.dev> <608133.patch.89e6632fe938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608133#discussion_r5076903459
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173832.KinBROB1vwnqzsKN5UjoUrsHr7OXxXqwF4I8nHYjx_E@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7624,6 +7624,11 @@ with pkgs;
>  
>    inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
>  
> +  discord = discord-electron;
> +  discord-ptb = discord-electron-ptb;
> +  discord-canary = discord-electron-canary;
> +  discord-development = discord-electron-development;

I am not sure if it is an issue, but overlays that override the top-level `discord` no longer affect `-canary` and others

So you probably shouldn't backport this PR to 26.11
