From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 30 Oct 2018 21:10:23 +0000
Message-ID: <46844.rc229487418@nixpkgs.nixlore.dev>
In-Reply-To: <46844.patch.efbf9afb17cc@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.patch.efbf9afb17cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r229487418
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cmake ninja
> +    intltool
> +    pkgconfig
> +  ]
> +  ++ [ wrapGAppsHook gobjectIntrospection ];
> +
> +  buildInputs = [
> +    pythonEnv

Python only seems to be used for build: https://github.com/manisandro/gImageReader/search?q=python&unscoped_q=python
