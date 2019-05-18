From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Sat, 18 May 2019 02:21:36 +0000
Message-ID: <60100.c493641257@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#issuecomment-493641257
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I should use `services.xserver.displayManager.gdm.wayland = false` but I didn't see "wayland" when I clicked on the gear icon.

Huh so doing that does https://gitlab.gnome.org/GNOME/gdm/blob/master/data/gdm.conf-custom.in#L4
but I don't see how GDM would no longer disable a wayland session. That isn't related.

What sessions does it display? The wayland one will be just `GNOME`.

**Edit:** that actually is the behavior of said option, don't know why I thought otherwise.
I'll push something that should make it actually usable.
