From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Sun, 02 Jun 2019 00:32:22 +0000
Message-ID: <62421.c497988202@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-497988202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd` is a transitive dependency of `dbus` (and `cracklib` of `systemd` via `pam`). We probably cannot get rid of `glib` or `glibc` and it would not be very helpful since GTK is based upon GLib. It should be probably possible to port it to gdbus which is part of GLib as many other programs did but since the public API depends on types from libdbus, it will not be possible in short term.
