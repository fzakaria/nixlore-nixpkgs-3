From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: Add metadata from lutris-unwrapped also to lutris
Date: Mon, 01 Jun 2020 22:03:11 +0000
Message-ID: <81107.rc433514490@nixpkgs.nixlore.dev>
In-Reply-To: <81107.rc395931017@nixpkgs.nixlore.dev>
References: <81107@nixpkgs.nixlore.dev> <81107.rc395931017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81107#discussion_r433514490
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
> @@ -113,5 +113,13 @@ in buildFHSUserEnv {
>      mkdir -p $out/share
>      ln -sf ${lutris-unwrapped}/share/applications $out/share
>      ln -sf ${lutris-unwrapped}/share/icons $out/share
> +    ln -s $out/bin/lutris-${lutris-unwrapped.version} $out/bin/lutris

this
