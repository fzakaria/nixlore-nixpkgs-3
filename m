From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frab: init at 2016-12-28 & module
Date: Wed, 25 Jan 2017 02:39:13 +0000
Message-ID: <22124.rc97699804@nixpkgs.nixlore.dev>
In-Reply-To: <22124.patch.fbf762e0b7ef@nixpkgs.nixlore.dev>
References: <22124@nixpkgs.nixlore.dev> <22124.patch.fbf762e0b7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22124#discussion_r97699804
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/frab.nix b/nixos/modules/services/web-apps/frab.nix
> @@ -0,0 +1,225 @@
> [...]
> +          ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") frabEnv)} \
> +          --set PATH '${lib.makeBinPath (with pkgs; [ nodejs file imagemagick ])}:$PATH' \
> +          --set RAKEOPT '-f ${package}/share/frab/Rakefile' \
> +          --run 'cd ${package}/share/frab'
> +      makeWrapper $out/bin/frab-bundle $out/bin/frab-rake \
> +          --add-flags "exec rake"
> +     '';
> +  };

I think this frab-rake would be very helpful to expose outside of the module. What do you think?
