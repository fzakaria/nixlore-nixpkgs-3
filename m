From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build vagrant from source
Date: Mon, 25 Dec 2017 20:45:25 +0000
Message-ID: <30952.c353890003@nixpkgs.nixlore.dev>
In-Reply-To: <30952@nixpkgs.nixlore.dev>
References: <30952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30952#issuecomment-353890003
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this locally, and it works great for me! I got the result `/nix/store/z0snfc044b5ha673s5pkqic7nwpdqc51-vagrant`. I've tested it with `vagrant global-status` and bringing an existing vagrant VM I had up and down.

The "You appear to be running Vagrant outside of the official installers" warning is pretty annoying, but agreed on not trying too hard to hack around it. We could get it to stop printing by setting `VAGRANT_INSTALLER_ENV=1` in a wrapper script, but that seems to have other implications inside vagrant code which will make it look inside `$VAGRANT_INSTALLER_EMBEDDED_DIR` for some stuff, and I don't understand those in depth. If anything, I imagine we could maintain a small patch to the vagrant executable to just comment out the line that prints that warning, so Nix users don't see an unnecessary warning all the time.
