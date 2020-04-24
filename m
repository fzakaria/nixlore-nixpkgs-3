From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 24 Apr 2020 17:03:45 +0000
Message-ID: <85553.rc414727563@nixpkgs.nixlore.dev>
In-Reply-To: <85553.rc414398618@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.rc414398618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r414727563
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    "-Denable_rtaudio=true"
> +    "-Denable_sdl=true"
> +    "-Dmanpage=true"
> +    "-Duser_manual=true"
> +  ];
> +
> +  preInstall = ''
> +    patchShebangs meson_post_install_wrap.sh

As commented in the code now, the file doesn't exist yet then.
