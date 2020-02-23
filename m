From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Sun, 23 Feb 2020 20:17:27 +0000
Message-ID: <77884.rc383034990@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc383030106@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc383030106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r383034990
X-GitHub-Login: jonringer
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

this is fine, isPy27 comes from the python package set, and will be set accordingly.
