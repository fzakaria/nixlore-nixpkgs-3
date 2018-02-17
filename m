From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Sat, 17 Feb 2018 13:19:52 +0000
Message-ID: <35005.c366441022@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366441022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to confirm choppy audio recording on https://jitsi.org/jitsi-meet/
when the alsa backend was enabled, but not in pulseaudio's case.
Until those bugs in the alsa backend are not fixed, we should set pulseaudio as default in firefox.
Users, who prefer the alsa backend, can set `pulseaudio = false;` in `~/.config/nixpkgs/config.nix`.
This does not require to recompile firefox.
