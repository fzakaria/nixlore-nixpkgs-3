From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Thu, 27 Feb 2020 00:47:55 +0000
Message-ID: <77884.rc384854313@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc384828497@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc384828497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384854313
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv-jsonipc/default.nix b/pkgs/development/python-modules/mpv-jsonipc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "08bs6qrcf5fi72jijmr2w7zs6aa5976dwv04f11ajwhj6i8kfq35";
> +  };
> +
> +  # 'mpv-jsonipc' does not have any tests
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ requests tqdm websocket_client ];
> +

Hm. It doesn't work. I'll look into this. Confusing since the application that uses this lib does still work... It didn't work with `python_mpv_jsonrpc` either... https://github.com/iwalton3/python-mpv-jsonipc/blob/master/setup.py
