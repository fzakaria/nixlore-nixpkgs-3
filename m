From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group `netdev` is missing when using Avahi
Date: Sun, 18 Jan 2015 15:11:18 +0000
Message-ID: <5404.c70411656@nixpkgs.nixlore.dev>
In-Reply-To: <5404@nixpkgs.nixlore.dev>
References: <5404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5404#issuecomment-70411656
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it seems that `plugdev` is really evil and it is not needed, since NixOS uses systemd. But unfortunatelly there are still packages that ship udev rules with references to `plugdev`.

On the other hand, `netdev` group seems to be completely harmless. I don’t what it is used for nowadays, I think NetworkManager used to decide whether user was allowed to create wifi connections based on membership in this group, but I’m pretty sure that right now I can do whaterver I want with networking with an empty `netdev` group.
Based on this I assume that the only real use for `netdev` right now is this avahi dbus rule. Avahi package creates this group in distros I checked (Gentoo, Fedora), so we should do this too.
