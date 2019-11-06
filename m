From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 19:16:26 +0000
Message-ID: <72860.rc343278451@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343278451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +        ] ++ optional withX11 ../common/x11.nix;
> +
> +        environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
> +
> +      };
> +
> +      testScript =
> +        optionalString withX11

Could we get the opening quotes on the same line as `optionalString` as is customary with arrays.
