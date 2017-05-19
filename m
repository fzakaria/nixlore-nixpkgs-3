From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to run Sway: "failed to load driver"
Date: Fri, 19 May 2017 09:33:33 +0000
Message-ID: <25871.c302656282@nixpkgs.nixlore.dev>
In-Reply-To: <25871@nixpkgs.nixlore.dev>
References: <25871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25871#issuecomment-302656282
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this one. Does `/run/opengl-driver` exist at all on your system? Do you have the X server module enabled? If not, I suspect that the DRI drivers won't be installed because `hardware.opengl.enable` isn't set to true by the xserver module — try setting `hardware.opengl.enable = true;` in your config, rebuilding the system, and then running sway again. Potentially this option should not be internal, or there should be a separate option for enabling wayland support without X. In any case, I think NixOS's wayland support isn't very fleshed out yet so you're probably in uncharted territory here.
