From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.pyqt5: 5.11.3 -> 5.12
Date: Mon, 25 Feb 2019 16:57:45 +0000
Message-ID: <56354.rc259920909@nixpkgs.nixlore.dev>
In-Reply-To: <56354.patch.ec783fbf55e4@nixpkgs.nixlore.dev>
References: <56354@nixpkgs.nixlore.dev> <56354.patch.ec783fbf55e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56354#discussion_r259920909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    mkdir -p "$out/share/sip/PyQt5"
> +
> +    # FIXME: Without --no-dist-info, I get
> +    #     unable to create /nix/store/yv4pzx3lxk3lscq0pw3hqzs7k4x76xsm-python3-3.7.2/lib/python3.7/site-packages/PyQtWebEngine-5.12.dist-info

I really don't see any configure option to fix this :(
