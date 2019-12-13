From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 14:55:02 +0000
Message-ID: <75247.rc357682583@nixpkgs.nixlore.dev>
In-Reply-To: <75247.rc357633671@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.rc357633671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357682583
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -0,0 +1,54 @@
> [...]
> +  name = "sway";
> +
> +  paths = [swayJoined];
> +
> +  version = sway-unwrapped.version;
> +
> +  buildInputs = []
> +    ++ (optional withGTKWrapper [wrapGAppsHook])

Did you move `wrapGAppsHook` to `nativeBuildInputs`?
Edit: Looked at the changes and it's in `nativeBuildInputs` now - if it still doesn't work we can of course keep `postBuild`.
