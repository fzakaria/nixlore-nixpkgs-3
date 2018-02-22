From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: 855c18b -> 1.1
Date: Thu, 22 Feb 2018 04:26:34 +0000
Message-ID: <26296.c367563748@nixpkgs.nixlore.dev>
In-Reply-To: <26296@nixpkgs.nixlore.dev>
References: <26296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26296#issuecomment-367563748
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc @Mic92 https://github.com/NixOS/nixpkgs/pull/35314

BTW autorandr is X11 only thing, no Wayland support. What is the best way to indicate that?
And that means you need `services.xserver.enable = true;` which adds `xorg.xrandr` to `environment.systemPackages`. So the only real use of above PR is autorandr package under non-NixOS distro with missing `xrandr` in path.
