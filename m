From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Tue, 02 Jun 2020 01:15:47 +0000
Message-ID: <86606.rc433569210@nixpkgs.nixlore.dev>
In-Reply-To: <86606.rc422468781@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.rc422468781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r433569210
X-GitHub-Login: alyssais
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

I’ll resort alphabetically :)
