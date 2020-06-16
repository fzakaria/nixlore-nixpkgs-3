From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Tue, 16 Jun 2020 07:26:42 +0000
Message-ID: <88698.rc440640384@nixpkgs.nixlore.dev>
In-Reply-To: <88698.rc440495178@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev> <88698.rc440495178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#discussion_r440640384
X-GitHub-Login: SFrijters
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

Indeed, as far as I can see https://github.com/SamSchott/maestral/blob/v1.1.0/maestral/daemon.py#L454 and below spawns a subprocess that tries to import maestral.daemon again.
