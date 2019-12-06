From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: init at 99 (and updates)
Date: Fri, 06 Dec 2019 18:17:39 +0000
Message-ID: <72306.rc354966021@nixpkgs.nixlore.dev>
In-Reply-To: <72306.rc354336332@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev> <72306.rc354336332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306#discussion_r354966021
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    desktopName = "Mindustry";
> +    exec = "mindustry";
> +    icon = "mindustry";
> +  };
> +
> +  postPatch = ''
> +    # Remove unbuildable iOS stuff
> +    sed -i '163,196d' build.gradle

Great idea, thank you! Updated.
