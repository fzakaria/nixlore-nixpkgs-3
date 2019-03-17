From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Sun, 17 Mar 2019 17:54:44 +0000
Message-ID: <57033.rc266250883@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc264209209@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc264209209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r266250883
X-GitHub-Login: Shou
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

I should've solved the conditional part now. Are there packages here that don't belong entirely in the PATH (and which ones)?
