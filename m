From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: init at 99 (and updates)
Date: Thu, 05 Dec 2019 14:15:48 +0000
Message-ID: <72306.rc354336332@nixpkgs.nixlore.dev>
In-Reply-To: <72306.patch.cc6105be2240@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev> <72306.patch.cc6105be2240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306#discussion_r354336332
X-GitHub-Login: chkno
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

Use `sed -i '/^project(":ios"){/,/^}/d' build.gradle` so these line numbers don't need to be updated with every version bump.
