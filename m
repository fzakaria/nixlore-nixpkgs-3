From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 11 Mar 2019 12:30:47 +0000
Message-ID: <57033.rc264209209@nixpkgs.nixlore.dev>
In-Reply-To: <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r264209209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    opusTools
> +    gstreamer
> +    nodejs
> +  ] ++ lib.optional alsaSupport [ alsaLib ffmpeg ]
> +    ++ lib.optional (!alsaSupport) pulseaudio
> +    ++ lib.optional systemTray py.pyqt5
> +    ++ lib.optional ffmpegSupport ffmpeg
> +    ++ lib.optional youtubeSupport youtube-dl;

All non-Python packages don't belong in here and should (conditionally) be added to `$PATH`.
