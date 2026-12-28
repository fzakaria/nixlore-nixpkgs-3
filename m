From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: expose Electron channels separately from Phoenix
Date: Mon, 28 Dec 2026 17:40:31 +0000
Message-ID: <608133.rc5076921043@nixpkgs.nixlore.dev>
In-Reply-To: <608133.patch.89e6632fe938@nixpkgs.nixlore.dev>
References: <608133@nixpkgs.nixlore.dev> <608133.patch.89e6632fe938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608133#discussion_r5076921043
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228174031.i8c8MgLRkOQ0CllUse10kz6Bvp3LzqnafFFCf4eCykw@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7624,6 +7624,11 @@ with pkgs;
>  
>    inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
>  
> +  discord = discord-electron;
> +  discord-ptb = discord-electron-ptb;
> +  discord-canary = discord-electron-canary;
> +  discord-development = discord-electron-development;

The tests for Vencord, Equicord, Moonlight, and OpenAsar still reference the top-level `discord` attribute, so they will break once we link `discord` to `discord-phoenix`. Can we change that now?
