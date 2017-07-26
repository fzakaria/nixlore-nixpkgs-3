From: "konimex" <konimex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 3.0.1 -> 3.2.0
Date: Wed, 26 Jul 2017 06:28:47 +0000
Message-ID: <27608.rc129490026@nixpkgs.nixlore.dev>
In-Reply-To: <27608.rc129472861@nixpkgs.nixlore.dev>
References: <27608@nixpkgs.nixlore.dev> <27608.rc129472861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27608#discussion_r129490026
X-GitHub-Login: konimex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
> @@ -2,25 +2,28 @@
> [...]
> -    substituteInPlace ./neofetch \
> -    --replace "/usr/share" "$out/share"
> -  '';
> +  # This patch is only needed so that Neofetch 3.2.0 can look for
> +  # configuration file, w3m directory (for fetching images) and ASCII
> +  # directory properly. It won't be needed in subsequent releases.
> +  patches = [
> +  ./config.patch

Just uploaded it to the release, so yeah it's available over HTTP.
