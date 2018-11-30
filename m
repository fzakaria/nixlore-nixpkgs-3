From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fped: init at unstable-2017-05-11
Date: Fri, 30 Nov 2018 18:44:12 +0000
Message-ID: <51285.rc237961844@nixpkgs.nixlore.dev>
In-Reply-To: <51285.patch.0e2d27f5af56@nixpkgs.nixlore.dev>
References: <51285@nixpkgs.nixlore.dev> <51285.patch.0e2d27f5af56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51285#discussion_r237961844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fped/default.nix b/pkgs/applications/science/electronics/fped/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    netpbm
> +  ];
> +
> +  buildInputs = [
> +    gtk2
> +  ];
> +
> +  # Although the makefile has an install target, it's hardcoded to use /bin/bash

You can use `makeFlags = [ "SHELL=${stdenv.interpreter}" ];
