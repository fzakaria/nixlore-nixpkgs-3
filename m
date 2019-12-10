From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestral: 0.4.2 -> 0.6.1
Date: Tue, 10 Dec 2019 05:52:16 +0000
Message-ID: <75417.rc355854261@nixpkgs.nixlore.dev>
In-Reply-To: <75417.patch.75f3ab6b689a@nixpkgs.nixlore.dev>
References: <75417@nixpkgs.nixlore.dev> <75417.patch.75f3ab6b689a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75417#discussion_r355854261
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral/default.nix b/pkgs/applications/networking/maestral/default.nix
> @@ -1,24 +1,38 @@
> [...]
> +    requests
> +    u-msgpack-python
> +    watchdog
>    ] ++ lib.optionals stdenv.isLinux [
> -    sdnotify systemd
> -  ] ++ lib.optional withGui pyqt5);
> +    sdnotify
> +    systemd

not sure if propagating theses is the right thing to do, personally I would wrap them
