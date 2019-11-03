From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Sun, 03 Nov 2019 16:52:02 +0000
Message-ID: <72282.c549156647@nixpkgs.nixlore.dev>
In-Reply-To: <72282@nixpkgs.nixlore.dev>
References: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-549156647
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding gsettings-desktop-schemas is probably not enough. You will also need to append `${pkgs.gsettings-desktop-schemas}/share` to `XDG_DATA_DIRS`. I'm not sure if we have an easy way to do that in appimage though.
