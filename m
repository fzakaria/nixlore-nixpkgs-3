From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Wed, 13 May 2020 12:28:03 +0000
Message-ID: <77834.c627948829@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-627948829
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, you should see `/run/opengl-driver[-32]` as soon as [`hardware.opengl.enable`](https://nixos.org/nixos/options.html#hardware.opengl.enable) is set to `true`, and binaries/libraries trying to load mesa, vdpau, cuda, … libraries should have their `RUNPATH` set look in these locations, either by themselves, or in some dispatcher libraries (like libglvnd).

This clearly could benefit from some more docs (both how it works in principle, and what components make use of it) - @ambrop72, @abbradar, @guibou, would you be willing to PR some docs on that?

Looking at what appears in `/run/opengl-driver[-32]`, and searching in nixpkgs for `/run/opengl-driver` should give at least some hints for the time being.
