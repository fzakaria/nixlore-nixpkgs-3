From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Wed, 14 Aug 2019 06:12:30 +0000
Message-ID: <66420.rc313716972@nixpkgs.nixlore.dev>
In-Reply-To: <66420.rc312707739@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev> <66420.rc312707739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#discussion_r313716972
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral/default.nix b/pkgs/applications/networking/maestral/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = (with python3Packages; [
> +    blinker click dropbox keyring keyrings-alt requests u-msgpack-python watchdog
> +  ] ++ lib.optional withGui pyqt5);
> +
> +  postInstall = ''
> +    makeWrapper $out/bin/maestral $out/bin/maestral-gui \
> +      --add-flags gui

Damn those impurities.... Thanks @ttuegel. Fixed.
