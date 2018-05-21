From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: liblgvnd fix for libGL.so in libpath
Date: Mon, 21 May 2018 09:17:44 +0000
Message-ID: <40150.c390600093@nixpkgs.nixlore.dev>
In-Reply-To: <40150@nixpkgs.nixlore.dev>
References: <40150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40150#issuecomment-390600093
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Got a moment to spare to reboot a few times. :)

Tested on NixOS unstable a48088769f1:

- `videoDrivers = [ "intel" ]` firmware set to integrated only: Works
- `videoDrivers = [ "nvidia" ]` firmware set to discrete only: Works
- `videoDrivers = [ "intel" ]` firmware set to optimus: Works with and without bumblebee.

Note that the glvnd changes meant that zoom did _not_ work in either case on master. That said, there might be a better way to add them than what I currently did, suggestions welcome. :)
