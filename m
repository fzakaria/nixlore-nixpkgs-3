From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mgba: 0.10.5 -> 0.11.0
Date: Thu, 24 Dec 2026 06:31:34 +0000
Message-ID: <606794.r6492166742@nixpkgs.nixlore.dev>
In-Reply-To: <606794@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794#pullrequestreview-6492166742
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested on x86_64-linux with an RTX 3090 (driver 620.85.02, Plasma Wayland). `mgba` and `mgba-qt` both launch and load a ROM, and I don't get the VDPAU warning on either Wayland or XWayland.
The warning comes from QtMultimedia's FFmpeg backend probing for hardware acceleration, not from `mGBA`. `libvdpau` falls back to nvidia when it can't detect a driver through DRI2, so it can show up on machines without an NVIDIA GPU. I don't think it needs a fix here.
Overall, just these two changes and we're good.
