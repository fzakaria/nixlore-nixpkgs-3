From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: add rstudio shell.nix example
Date: Fri, 03 Nov 2017 15:58:44 +0000
Message-ID: <31192.rc148823874@nixpkgs.nixlore.dev>
In-Reply-To: <31192.rc148802114@nixpkgs.nixlore.dev>
References: <31192@nixpkgs.nixlore.dev> <31192.rc148802114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31192#discussion_r148823874
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
> @@ -79,6 +79,30 @@ environment, see `rstudioWrapper`, which functions similarly to
> [...]
> +let
> +  roverlay = self: super: {
> +    rstudioEnv = super.rstudioWrapper.override {
> +      packages = with self.rPackages; [ tidyverse ];
> +    };
> +  };
> +
> +  pkgs = nixpkgsFunc { overlays = [ roverlay ]; };

Well, examples are great, so I'm all for it.
