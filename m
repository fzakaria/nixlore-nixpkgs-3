From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 10:44:48 +0000
Message-ID: <52021.rc241713228@nixpkgs.nixlore.dev>
In-Reply-To: <52021.rc241704879@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.rc241704879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241713228
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  unpackPhase = ''
> +    unzip $src
> +    '';
> +
> +  configurePhase = ''
> +    cd fltrator*
> +    sed -i "s%home += \"fltrator/\"%home = \"$out/fltrator/\"%" src/fltrator.cxx
> +    sed -i "s%home += \"fltrator/\"%home = \"$out/fltrator/\"%" src/fltrator-landscape.cxx

config are saved in an fltk-dependant path, but the level editor save modified level in the out path. I don't know how to solve this. I suppose I can left this in this state.
