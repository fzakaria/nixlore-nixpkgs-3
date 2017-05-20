From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hss: init at 1.0.1
Date: Sat, 20 May 2017 07:34:04 +0000
Message-ID: <25936.rc117604154@nixpkgs.nixlore.dev>
In-Reply-To: <25936.patch.13965b3274fe@nixpkgs.nixlore.dev>
References: <25936@nixpkgs.nixlore.dev> <25936.patch.13965b3274fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25936#discussion_r117604154
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hss/default.nix b/pkgs/tools/networking/hss/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +bundlerEnv rec {
> +  name = "hss-${version}";
> +  version = "1.0.1";
> +
> +  inherit ruby;
> +  gemfile  = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset   = ./gemset.nix;

Just use `gemdir = ./.;` instead of the three lines above.
