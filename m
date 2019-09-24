From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Tue, 24 Sep 2019 20:34:06 +0000
Message-ID: <69342.rc327821105@nixpkgs.nixlore.dev>
In-Reply-To: <69342.rc327799415@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev> <69342.rc327799415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#discussion_r327821105
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15252,7 +15252,9 @@ in
>  
>    shaarli-material = callPackage ../servers/web-apps/shaarli/material-theme.nix { };
>  
> -  matomo = callPackage ../servers/web-apps/matomo { };
> +  inherit (callPackage ../servers/web-apps/matomo {})

What's the difference? IIRC it seemed kind of arbitrary which one people used for multiple packages.
