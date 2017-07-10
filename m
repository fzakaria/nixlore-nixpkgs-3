From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autofs documentation incorrect
Date: Mon, 10 Jul 2017 09:12:51 +0000
Message-ID: <27202.c314050499@nixpkgs.nixlore.dev>
In-Reply-To: <27202@nixpkgs.nixlore.dev>
References: <27202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27202#issuecomment-314050499
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @Mic92: I would prefer if autofs were not removed. I use it to do things which systemd's automount units alone cannot do, specifically:

1. Mounting network shares based on the path name (automount units have to refer to a path known up-front, autofs can mount e.g. `/net/$my-server-name/$my-share-name` in an intelligent way).
2. Getting credentials out of my password database; my autofs script can run some commands to ask for this, systemd automount units cannot, so I would need to have unencrypted credentials lying around.

I think I could get around this by writing out a big list of automount units for every share I ever use, and then converting my password database access scripts into some combination of units that trigger before and after the mount to store and erase the credentials, but I'd prefer not to have to do this since I have about 8 lines of autofs config currently doing the job perfectly.

If I put it under the glorious control of systemd I will also have to rebuild my system configuration / edit my fstab / reload systemd / go back to manual mount commands whenever I am plugged into a new network or need to use a new network disk.

I do recognise the maintenance burden of keeping it, and I could stick it into a module (edit: as in, for my local use only) if it really is a big headache for you guys.
