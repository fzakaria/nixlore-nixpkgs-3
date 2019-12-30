From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Mon, 30 Dec 2019 10:17:38 +0000
Message-ID: <65391.rc361948575@nixpkgs.nixlore.dev>
In-Reply-To: <65391.rc361856789@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev> <65391.rc361856789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r361948575
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    libXcomposite libXext libXrandr libXtst libSM libICE libxcb ]);
> +
> +  profile = ''
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +  '';
> +
> +  src = fetchurl {
> +    url = "https://public-cdn.cloud.unity3d.com/hub/prod/UnityHub.AppImage";

for posterity


> Unity doesn't provide version-specific urls for Unity Hub so on every update there will be some period where the sum is incorrect until I find time to update the package.
> 
> Then even after I update the package, the CDN will keep serving the old version for a while to some people...
> 
> There isn't much that I can do to make this better, so please be patient.
