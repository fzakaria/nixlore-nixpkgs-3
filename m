From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Sun, 23 Feb 2020 19:07:51 +0000
Message-ID: <77884.rc383030106@nixpkgs.nixlore.dev>
In-Reply-To: <77884@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r383030106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv-jsonipc/default.nix b/pkgs/development/python-modules/mpv-jsonipc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # doesn't include tests
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ requests tqdm websocket_client ];
> +
> +  checkInputs = [ pytest pillow ]
> +    ++ lib.optionals isPy27 [ mock ];

I think you can inspect the version of `python` via some attribute of it. So please try and use that and don't import `isPy27`.
