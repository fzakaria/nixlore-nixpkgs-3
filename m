From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile: build with okular for embedded viewer
Date: Sun, 23 Apr 2017 15:45:58 +0000
Message-ID: <25151.rc112837707@nixpkgs.nixlore.dev>
In-Reply-To: <25151.patch.a667897e0436@nixpkgs.nixlore.dev>
References: <25151@nixpkgs.nixlore.dev> <25151.patch.a667897e0436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25151#discussion_r112837707
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kile/default.nix b/pkgs/applications/editors/kile/default.nix
> @@ -48,6 +49,7 @@ let
>          kparts
>          ktexteditor
>          kwindowsystem
> +        okular.unwrapped

You should also add Okular to the `paths` argument of `kdeWrapper` below, otherwise Kile will not find Okular at runtime unless it is installed system-wide.
