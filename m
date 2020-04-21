From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Tue, 21 Apr 2020 16:23:01 +0000
Message-ID: <85690.rc412303218@nixpkgs.nixlore.dev>
In-Reply-To: <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412303218
X-GitHub-Login: notpeelz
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

I'm not sure whether `wrapQtAppsHook` is needed (or preferable) in this case, considering it's a library.
I tried to follow the obs-v4l2sink README's build steps as closely as possible and this approach seemed to work.
