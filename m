From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: Fix pulseaudio tmpfiles structure
Date: Wed, 26 Feb 2020 16:44:24 +0000
Message-ID: <80274.c591524953@nixpkgs.nixlore.dev>
In-Reply-To: <80274@nixpkgs.nixlore.dev>
References: <80274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80274#issuecomment-591524953
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because of the `switch` causing the `tmpfiles` rules to be re-applied. On your running system the path `/run/gdm/.config/pulse` is a symlink pointing to the generated `default.pa`, so the command
```
 "d /run/gdm/.config/pulse 0711 gdm gdm" 
```
fails.

The workaround is to use `nixos-rebuild boot` this time around instead.
