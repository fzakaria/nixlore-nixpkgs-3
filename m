From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` switches out of graphical mode
Date: Sun, 07 Aug 2016 18:57:51 +0000
Message-ID: <17560.c238101121@nixpkgs.nixlore.dev>
In-Reply-To: <17560@nixpkgs.nixlore.dev>
References: <17560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17560#issuecomment-238101121
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally `nixos-rebuild` never restarts the `display-manager.service`, exactly to keep the X session. However, I've seen e.g. xfce session paralyzed after dbus.service gets restarted.

I personally use `nixos-rebuild switch` only for "smaller" changes and tend to prefer `nixos-rebuild boot` overall. (Actually I prefer to manage almost all packages I use by `nix-env`, but that's another story.)
