From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sun, 04 Feb 2018 21:00:40 +0000
Message-ID: <32806.c362939227@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362939227
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some more debugging:

* I saw `gdm-x-session` in the logs a lot, and thought it might not be launching with wayland.  I added debugging statements to see the program that `gdm` was running, and it does actually run `gdm-wayland-session`.  I believe that the x session is gdm itself.

* Inside the qemu environment, there is the log message `Feb 04 20:50:10 nixos gnome-session-f[1238]: Cannot open display:` - that could be interesting.  I grepped mutter, gnome-shell and gdm; but I don't know where the message is coming from.
