From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace resumeDevice with autodetection of hibernation partition
Date: Wed, 24 Sep 2014 15:15:50 +0000
Message-ID: <4244.c56685672@nixpkgs.nixlore.dev>
In-Reply-To: <4244@nixpkgs.nixlore.dev>
References: <4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4244#issuecomment-56685672
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

As an optimization, it may be possible to get the suspend device from udev (since presumably it has already called blkid on known devices). See e.g. `udevadm info --export-db`.
