From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal: 1.24.3 -> 1.25.2
Date: Tue, 15 Dec 2026 14:07:35 +0000
Message-ID: <474739.r6352673513@nixpkgs.nixlore.dev>
In-Reply-To: <474739@nixpkgs.nixlore.dev>
References: <474739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474739#pullrequestreview-6352673513
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tested on a master base:
- builds and the pkg-config test pass on x86_64-linux, aarch64-linux and aarch64-darwin
- freealut (all three) and alure (linux-only) rebuild against it
- same soname and the same 176 exported symbols as 1.24.3 and the PipeWire/PulseAudio/ALSA backends are still linked
- openal-info works, and altonegen plays a 440 Hz tone through the wave backend

Assisted-by: Claude Code (claude-opus-5-5)

Reviewed-by: iedame <iedame@users.noreply.github.com>
