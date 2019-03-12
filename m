From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Tue, 12 Mar 2019 02:12:06 +0000
Message-ID: <56988.c471821419@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-471821419
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if the assertion is right there.

Right autologin with an upstream session doesn't work in sddm and lightdm at the moment. I left these asserts when doing https://github.com/NixOS/nixpkgs/pull/44497. I reasoned that the assert was in place to avoid getting stuck in a bad auto login (the upstream sessions isn't available at eval time). 

That's fixed in https://github.com/NixOS/nixpkgs/pull/53843, though it's a bit messy, partly due to the windowManager/desktopManager split which `sessionPackages` doesn't have. Though I think I've come up with a solution that would rework `desktopManager.default` so it could be used to pick sessions from `sessionPackages` instead of introducing a new `displayManager.defaultSession` option. That might be preferable.
