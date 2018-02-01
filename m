From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Thu, 01 Feb 2018 15:23:38 +0000
Message-ID: <33787.rc165388703@nixpkgs.nixlore.dev>
In-Reply-To: <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev> <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#discussion_r165388703
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  LRELEASE="${qt.qttools.dev}/bin/lrelease";
> +  LUPDATE="${qt.qttools.dev}/bin/lupdate";
> +
> +  configurePhase = with stdenv.lib; let
> +    debugFlag = optionalString withDebug "--enable-debug";
> +  in ''
> +    ./autogen.sh
> +    ./configure --prefix=$out ${debugFlag} --enable-libusb $configureFlags

Please set the `configureFlags` attribute (it's a list) and use the default configurePhase for autogen (something like including `pkgs.autogen` in `nativeBuildInputs` should do it). Then it's also easy to add the `--enable-debug` flag for people that need it and you won't have to add an option for it.
