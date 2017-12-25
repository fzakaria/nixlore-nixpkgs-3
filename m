From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-steam-integration: init at 0.7.2
Date: Mon, 25 Dec 2017 15:29:17 +0000
Message-ID: <33051.rc158648287@nixpkgs.nixlore.dev>
In-Reply-To: <33051@nixpkgs.nixlore.dev>
References: <33051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33051#discussion_r158648287
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/linux-steam-integration.nix b/pkgs/games/steam/linux-steam-integration.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "linux-steam-integration";
> +    rev = "851f354f9f3a87fb294dd32d68e6f932f16117f9";
> +    sha256 = "0yn71fvjqi63dxk04jsndb26pgipl0nla10sy94bi7q95pk3sdf6";
> +    fetchSubmodules = true;
> +  };
> +
> +  steamBinPath = "${stdenv.lib.makeBinPath (with pkgs; [ steam ])}/steam";
> +  zenityBinPath = "${stdenv.lib.makeBinPath (with pkgs; [ zenity ])}/zenity";

these two can go in a let expression since they're not actual arguments for `mkDerivation`
