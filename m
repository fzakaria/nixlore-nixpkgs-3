From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn can not start nixos-on-nixos
Date: Thu, 16 Sep 2021 17:55:32 +0000
Message-ID: <40367.c921111613@nixpkgs.nixlore.dev>
In-Reply-To: <40367@nixpkgs.nixlore.dev>
References: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367#issuecomment-921111613
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure https://github.com/NixOS/nixpkgs/pull/74316 is a solution for this.

`systemd-nspawn` can be invoked on any `--image`, not necessarily those part of the NixOS (host) system configuration.

We should probably move/symlink `init` into a location that the `systemd-nspawn` binary is capable to find and start.

It's probably a more generic fix (enabling booting NixOS images from other distributions) than just patching it in our systemd derivation.
