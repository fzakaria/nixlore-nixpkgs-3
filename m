From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:38:07 +0000
Message-ID: <64309.rc304035237@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.1688dc72e5ce@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.1688dc72e5ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304035237
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/default.nix b/pkgs/applications/misc/clight/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    popt
> +    upower
> +    clightd
> +    systemd
> +    geoclue2
> +    libconfig
> +  ] ++ optional (withGeoclue) geoclue2
> +    ++ optional (withUpower) upower;

Nit: No need to use parens here, same in the `clightd` derivation
