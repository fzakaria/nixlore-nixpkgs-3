From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] all-packages.nix: move defaults to package files continues^3
Date: Wed, 20 Feb 2019 13:12:34 +0000
Message-ID: <56088.c465568031@nixpkgs.nixlore.dev>
In-Reply-To: <56088@nixpkgs.nixlore.dev>
References: <56088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56088#issuecomment-465568031
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ

> wxgtk

`libGLSupported` is defined as `lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms` in `all-packages.nix` :)

> blueman, mpv

Yes, these are fixes for `system`s not built by hydra and ofborg. Outside Linux (and emulation of Linux by FreeBSD and Illumos) people don't normally run PulseAudio and only Linux (and emulations) has ALSA. But these are a noop for stuff hydra builds.
