From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electrum-LTC: init at 2.6.4.2
Date: Fri, 05 May 2017 20:16:34 +0000
Message-ID: <25544.rc115079456@nixpkgs.nixlore.dev>
In-Reply-To: <25544.patch.fe792c46d09e@nixpkgs.nixlore.dev>
References: <25544@nixpkgs.nixlore.dev> <25544.patch.fe792c46d09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25544#discussion_r115079456
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  preBuild = ''
> +    sed -i 's,usr_share = .*,usr_share = "'$out'/share",g' setup.py
> +    pyrcc4 icons.qrc -o gui/qt/icons_rc.py
> +    # Recording the creation timestamps introduces indeterminism to the build
> +    sed -i '/Created: .*/d' gui/qt/icons_rc.py
> +  '';
> +
> +  doInstallCheck = true;

`buildPythonApplication` runs the `installCheckPhase` by default, but we just call it `installCheckPhase`. So here you can skip the `doInstallCheck` line and write `checkPhase` instead of `installCheckPhase`.
