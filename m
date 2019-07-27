From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sat, 27 Jul 2019 19:06:27 +0000
Message-ID: <65438.rc307974717@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r307974717
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    comment = desc;
> +    type = "Application";
> +    categories = "Game;RolePlaying;";
> +    genericName = pname;
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

Just say `inherit pname` and this is done for you automatically.
