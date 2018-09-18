From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Tue, 18 Sep 2018 08:57:15 +0000
Message-ID: <46274.c422312995@nixpkgs.nixlore.dev>
In-Reply-To: <46274@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#issuecomment-422312995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, only packages listed in build inputs get added to the `PKG_CONFIG_PATH`. You can add pygobject there.

Right, `gtk-update-icon-cache` is not good for us, we have `hicolor-icon-theme` setup hook removing the generated cache file for us, though, maybe we should still run the file in case the glib-compile-schemas is ever uncommented. See, for example, this for how to make it runnable:

https://github.com/NixOS/nixpkgs/blob/874b045cc891e45f7e391a9fca16aa69b45320ff/pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix#L29-L32
