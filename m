From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM (Wayland) falls back to X if GNOME3 is not enabled
Date: Sun, 22 Dec 2019 09:45:46 +0000
Message-ID: <76169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76169
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled the gnome3 logs and still couldn't get good logs. But from the flickering and `ps aux | grep gnome-x` output, I can confirm that GDM was not launching with Wayland.

But I knew it worked before, so I enabled GNOME3 as I normally do (`services.desktopManager.gnome3.enable = true`) and then GDM started working as expected, showing and launching Wayland sessions as well.

Presumably GDM should work with Wayland even if Gnome 3 is not being used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76169
