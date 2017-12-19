From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Tue, 19 Dec 2017 16:51:55 +0000
Message-ID: <5071.c352818485@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-352818485
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an anecdote, I tried following instructions here ("Run `gnome-shell --wayland`"), which failed because there's no /dev/dri directory and thus no KMS device.

The device does exist, as per /proc/devices, but there's no udev rule creating the device nodes -- and I'm not sure what's supposed to do so. Presumably that happens as part of the normal X infrastructure, which I've deliberately disabled. A Wayland-based system shouldn't need to be running an X window manager.
