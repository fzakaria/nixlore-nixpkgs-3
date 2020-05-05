From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: fix gtk wrapper
Date: Tue, 05 May 2020 19:13:37 +0000
Message-ID: <86960.rc420345396@nixpkgs.nixlore.dev>
In-Reply-To: <86960.patch.d2ce9cdf4bb3@nixpkgs.nixlore.dev>
References: <86960@nixpkgs.nixlore.dev> <86960.patch.d2ce9cdf4bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86960#discussion_r420345396
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -30,15 +30,17 @@ in symlinkJoin {
>    paths = (optional withBaseWrapper baseWrapper)
>      ++ [ sway-unwrapped ];
>  
> -  nativeBuildInputs = [ makeWrapper ]
> -    ++ (optional withGtkWrapper wrapGAppsHook);

What's the reason to remove `nativeBuildInputs`? Did that really break something? Because technically that's where `makeWrapper` and `wrapGAppsHook` belong (IIRC this currently doesn't help much for `symlinkJoin`, but there could be breaking changes in the future).
