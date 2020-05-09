From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Sat, 09 May 2020 08:22:35 +0000
Message-ID: <86606.rc422468781@nixpkgs.nixlore.dev>
In-Reply-To: <86606.patch.80dbf71cff0d@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.patch.80dbf71cff0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r422468781
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22509,6 +22509,16 @@ in
> [...]
> +  wayfireApplications-unwrapped = callPackage ../applications/window-managers/wayfire/applications.nix { };
> +  wayfirePlugins = callPackage ../applications/window-managers/wayfire/plugins.nix {
> +    inherit (wayfireApplications-unwrapped) wayfire;
> +  };
> +
> +  wayfireApplications = wayfireApplications-unwrapped.withPlugins (plugins: [ plugins.wf-shell ]);
> +  inherit (wayfireApplications) wayfire wcm;
> +

I would prefer these to be sorted alphanumerical. Maybe like this:

```
wayfireApplications = wayfireApplications-unwrapped.withPlugins (plugins: [ plugins.wf-shell ]);
inherit (wayfireApplications) wayfire wcm;
wayfireApplications-unwrapped = callPackage ../applications/window-managers/wayfire/applications.nix { };
wayfirePlugins = callPackage ../applications/window-managers/wayfire/plugins.nix {
  inherit (wayfireApplications-unwrapped) wayfire;
};
wf-config = callPackage ../applications/window-managers/wayfire/wf-config.nix { };
```
Also: How does this work without defining `wcm` as a package?
