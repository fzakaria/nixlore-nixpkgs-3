From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Sat, 27 Mar 2021 12:59:22 +0000
Message-ID: <80113.rc602716405@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc602646239@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc602646239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r602716405
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      )
> +      }
> +      '';
> +
> +  installPhase = ''
> +    odir=$out/share/StevenBlack-hosts
> +    mkdir -p $odir
> +    cp {.,$odir}/hosts

This would copy everything from `.`, including many build files, in `$odir` and we only want `hosts`.
