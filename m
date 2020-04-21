From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Tue, 21 Apr 2020 22:40:49 +0000
Message-ID: <85690.rc412540342@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412303218@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412303218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412540342
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +    rev = version;
> +    sha256 = "0l4lavaywih5lzwgxcbnvdrxhpvkrmh56li06s3aryikngxwsk3z";
>    };
>  
> -  nativeBuildInputs = [ cmake pkgconfig wrapQtAppsHook ];
> -  buildInputs = [ obs-studio ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qt5.qtbase.dev obs-studio ];

`wrapQtAppsHook` would be a no-op if there are no executables, AFAIK.
