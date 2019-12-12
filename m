From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Thu, 12 Dec 2019 13:17:07 +0000
Message-ID: <75505.rc357138584@nixpkgs.nixlore.dev>
In-Reply-To: <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev> <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#discussion_r357138584
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, libsecret
> +, libgnome-keyring
> +, coreutils
> +, gawk
> +, xdg_utils
> +, systemd }:
> +
> +assert stdenv.hostPlatform.system == "x86_64-linux";

this assert is completely unneeded, there's meta.platforms
