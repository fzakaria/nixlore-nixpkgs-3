From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Fri, 20 Oct 2017 14:34:12 +0000
Message-ID: <30493.c338224367@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-338224367
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Thanks. I've took your updated patch and nixos-sway.nix, did
> I import it and have no other xserver-related config

the same. And it works fine for me. To debug try following:
1. Use your normal config with xserver and xmonad
2. Put `programs.sway.enable = true;` there, do rebuild
3. Switch to console tty (ctrl+alt+f1), login here
4. Run `sway -Vd >/tmp/sway.log 2>&1` (you would like to start it via `dbus-launch` to have bar)
