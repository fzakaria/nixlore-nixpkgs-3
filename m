From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Sun, 27 Aug 2017 17:30:47 +0000
Message-ID: <28053.c325212525@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-325212525
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting `XDG_DATA_DIRS` for `dbus-daemon` to `.nix-profile/share` I can see the file being picked up with strace, but them the user service is in a different path `.nix-profile/etc/systemd/user/` so we are still in a broken situation. I followed the paths from dbus to systemd which seems to just check `/etc/systemd/user`, so I don't think user installed activations ever worked?
