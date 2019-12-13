From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 14:46:43 +0000
Message-ID: <75247.rc357678707@nixpkgs.nixlore.dev>
In-Reply-To: <75247.rc357633762@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.rc357633762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357678707
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  paths = [swayJoined];
> +
> +  version = sway-unwrapped.version;
> +
> +  buildInputs = []
> +    ++ (optional withGTKWrapper [wrapGAppsHook])
> +    ++ sway-unwrapped.buildInputs;

Like for the `postBuild` hook, if I drop the `sway-unwrapped.buildInputs` the GTK Wrapper seems to miss some variables and `gsettings` seems to stop working again.
