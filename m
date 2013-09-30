From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade polkit
Date: Mon, 30 Sep 2013 15:04:44 +0000
Message-ID: <1027.c25370298@nixpkgs.nixlore.dev>
In-Reply-To: <1027@nixpkgs.nixlore.dev>
References: <1027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1027#issuecomment-25370298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's "non-critical" problem, so do we hurry with this directly into master?

Making stuff build wasn't difficult https://github.com/vcunat/nixpkgs/commit/f189ef28c84fa1fc0569c68a0fa7f7d7917b8f95 . I tried building polkit_gnome, udisks*, xfce4session, kdelibs... no problem encountered, so hopefully the API changes won't be a problem. I haven't tested running yet, though, postponing it before merge to master.

The package requires a javascript interpreter now, which isn't much to my liking, but currently it's _just_ around 10 MB.

Side issue: I noticed that packages use very differing **systemd unit dirs** `git grep 'with-systemdsystemunitdir'`. From the nixos systemd module I inferred that the preferred path should be `$(out)/etc/systemd/system`. Am I missing something, or are the units for these packages unused so far?
