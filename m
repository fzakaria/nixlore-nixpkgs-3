From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semver-tool: init at 2.1.0
Date: Sun, 31 Mar 2019 18:59:24 +0000
Message-ID: <58581.rc270679784@nixpkgs.nixlore.dev>
In-Reply-To: <58581.rc270646588@nixpkgs.nixlore.dev>
References: <58581@nixpkgs.nixlore.dev> <58581.rc270646588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58581#discussion_r270679784
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fsaintjacques";
> +    repo = "semver-tool";
> +    rev = version;
> +    sha256 = "0lpwsa86qb5w6vbnsn892nb3qpxxx9ifxch8pw3ahzx2dqhdgnrr";
> +  };
> +
> +  buildPhase = "true"; # otherwise we try to 'make' which fails.

> Why not `build = false;` ?

And `configure = false` would be better too.

We also use `dontConfigure` but it actually doesn't exist yet and were just hoping that it will someday.
