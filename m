From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electrum-LTC: init at 2.6.4.2
Date: Sat, 06 May 2017 08:23:03 +0000
Message-ID: <25544.rc115115726@nixpkgs.nixlore.dev>
In-Reply-To: <25544.patch.fe792c46d09e@nixpkgs.nixlore.dev>
References: <25544@nixpkgs.nixlore.dev> <25544.patch.fe792c46d09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25544#discussion_r115115726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  preBuild = ''
> +    sed -i 's,usr_share = .*,usr_share = "'$out'/share",g' setup.py
> +    pyrcc4 icons.qrc -o gui/qt/icons_rc.py
> +    # Recording the creation timestamps introduces indeterminism to the build
> +    sed -i '/Created: .*/d' gui/qt/icons_rc.py
> +  '';
> +
> +  checkPhase = ''

While not a requirement it is probably nicer to make this a `postPatch` so that when one passes in `patches` they will actually be applied.
