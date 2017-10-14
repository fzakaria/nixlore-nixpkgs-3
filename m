From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Sat, 14 Oct 2017 06:54:00 +0000
Message-ID: <30330.rc144688112@nixpkgs.nixlore.dev>
In-Reply-To: <30330.patch.8ba84deeaa18@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev> <30330.patch.8ba84deeaa18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#discussion_r144688112
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src=fetchFromGitHub{
> +    owner = "rycee";
> +    repo = "home-manager";
> +    rev = "7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
> +    sha256 = "04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
> +  };
> +  buildInputs=[makeWrapper];
> +  phases = [ "installPhase" ];

You probably in general don't want to override ```phases```. Instead specifically exclude the phases you don't need. In this case that will probably be ```dontBuild = true;```.
