From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] all-packages.nix: move defaults to package files continues^3
Date: Wed, 20 Feb 2019 13:03:03 +0000
Message-ID: <56088.c465564842@nixpkgs.nixlore.dev>
In-Reply-To: <56088@nixpkgs.nixlore.dev>
References: <56088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56088#issuecomment-465564842
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things that are also changed:

blueman: `withPulseAudio ? config.pulseaudio or stdenv.isLinux` instead of `withPulseAudio = config.pulseaudio or true;`
wxgtk: `withMesa ? libGLSupported` instead of `withMesa = lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms;`
mpv: `stdenv.isLinux` instead of `!stdenv.isDarwin;`

All of this is probably okay, but I wanted to mention it
