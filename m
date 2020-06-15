From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Mon, 15 Jun 2020 23:09:24 +0000
Message-ID: <88698.rc440495178@nixpkgs.nixlore.dev>
In-Reply-To: <88698.patch.008a3358f8e2@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev> <88698.patch.008a3358f8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#discussion_r440495178
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    u-msgpack-python
> +    watchdog
> +  ] ++ stdenv.lib.optionals stdenv.isLinux [
> +    sdnotify
> +    systemd
> +  ];
> +
> +  makeWrapperArgs = [

Are you sure this is necessary? `buildPythonApplication` and `buildPythonPackage` should take care of this.
