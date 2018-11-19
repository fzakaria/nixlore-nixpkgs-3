From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Mon, 19 Nov 2018 16:18:34 +0000
Message-ID: <50003.rc234683978@nixpkgs.nixlore.dev>
In-Reply-To: <50003.rc234622603@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.rc234622603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r234683978
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -7,6 +7,70 @@ let
> [...]
> +    '';
> +  };
> +
> +  npm2nix = nodePackages."npm2nix-git://github.com/NixOS/npm2nix.git#5.12.0".override {
> +    postInstall = "npm run-script prepublish";
> +  };
> +
> +  phantomjs = nodePackages.phantomjs.override {

Mhm. Do we actually need `nodePackages.phantomjs` or is `phantomjs` enough?
