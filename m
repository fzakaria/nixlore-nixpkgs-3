From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Tue, 10 Feb 2015 15:29:46 +0000
Message-ID: <4414.c73718728@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73718728
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't much like that bash+libc case, as dbus is a single package upstream artificially split by us. The split used to be needed before systemd-212 ee9c068b, but I guess we should completely collapse dbus now. (Some splitting could be done afterwards with multiple outputs.)

The sizes are ~0.5MB for -libs and ~1MB for -tools (containing also the daemon), so that's not too bad. There are some extra build+runtime dependencies in -tools, which might have a larger impact.

What do _you_/others think?
