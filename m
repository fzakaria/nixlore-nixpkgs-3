From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Thu, 02 Apr 2020 11:15:55 +0000
Message-ID: <79343.rc402235422@nixpkgs.nixlore.dev>
In-Reply-To: <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r402235422
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +, libX11
> +, libxcb
> +, libXi
> +, ncurses5
> +, qtbase
> +, zlib
> +}:
> +with lib;

I just now noticed that this `with` isn't necessary at all. Given the previously linked IRC discussion, it should probably be removed. I don't think its important enough to hold off merge even longer though.
