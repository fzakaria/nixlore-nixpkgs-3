From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: point Soloist at PipeWire's config
Date: Wed, 16 Dec 2026 22:25:26 +0000
Message-ID: <603316.r6381522691@nixpkgs.nixlore.dev>
In-Reply-To: <603316@nixpkgs.nixlore.dev>
References: <603316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603316#pullrequestreview-6381522691
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@tiago80673
Tested on NixOS 26.05 (x86_64-linux, PipeWire 1.6.6 daemon, Soloist 1.3.10.41), building both the base commit and this PR.

Before: Soloist logs PipeWire client.conf not found in standard locations; skipping PipeWire, then Unable to initialize AudioDriver, using dummy. On my machine the libpulse fallback didn't work either, so playback failed entirely with playback_error_audio_driver.

After: Soloist logs Using Pipewire, its stream links into spotifast.soloist.<id>, and that sink's output reaches the hardware sink. Playback, the spectrum visualizer and MilkDrop all work.

I also confirmed the client.conf.d side effect you described. --set-default seems like a reasonable trade-off, and concord-tui does the same.

Two non-blocking nits:
- Could you mention in the code comment that client.conf.d drop-ins are skipped?
- Please replace the Co-Authored-By: Claude trailer with Assisted-by:, per the nixpkgs AI policy.

Reviewed-by: DmitrySkibitsky <DmitrySkibitsky@users.noreply.github.com>
