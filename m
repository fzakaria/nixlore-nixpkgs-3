From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Tue, 05 Mar 2019 08:53:18 +0000
Message-ID: <56486.rc262398305@nixpkgs.nixlore.dev>
In-Reply-To: <56486.patch.9bcdf81708e6@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev> <56486.patch.9bcdf81708e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#discussion_r262398305
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -0,0 +1,54 @@
> [...]
> +    (stdenv.lib.optional withGrass grass) ++ pythonBuildInputs;
> +
> +  nativeBuildInputs = [ cmake flex bison ninja ];
> +
> +  # Force this pyqt_sip_dir variable to point to the sip dir in PyQt5
> +  #
> +  # TODO: Correct PyQt5 to provide the expected directory and fix
> +  # build to use PYQT5_SIP_DIR consistently.

I guess resolving that TODO is something for after the 19.03 release and/or out-of-scope for this PR?
