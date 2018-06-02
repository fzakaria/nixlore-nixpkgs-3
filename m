From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Sat, 02 Jun 2018 22:42:05 +0000
Message-ID: <41392.c394122085@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-394122085
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't happen if you have X11 enabled. Is X11 enabled on your system ? What kind of Desktop are you running? Your `configuration.nix` should contain `services.xserver.enable = true;`. This sets `hardware.opengl.enable = true;`, which creates the drivers in `/run/opengl-driver`.
