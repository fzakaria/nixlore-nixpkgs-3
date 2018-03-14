From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:24:53 +0000
Message-ID: <36881.c372892467@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372892467
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually like X11 (good parts, including being a server) and PulseAudio more than Wayland and ALSA, so it's consistent. I'm quite sure people like Wayland because it's new, not because it's not a server.

Anyway, it is beyond the point: the actual problem here (I think) is that you want to replace `libpulse` implementation with one that talks with ALSA directly, and that is not possible without a mass rebuild, unless you own a build server.

In that case, why not just add `libcardiacarrest` to `LD_LIBRARY_PATH`? Original `libpulse` will still be in the store, but apps that support ALSA as a fallback will use it directly.
