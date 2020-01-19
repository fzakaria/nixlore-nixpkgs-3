From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/multitouch: remove (properly known as mtrack)
Date: Sun, 19 Jan 2020 01:07:22 +0000
Message-ID: <78004.c575954398@nixpkgs.nixlore.dev>
In-Reply-To: <78004@nixpkgs.nixlore.dev>
References: <78004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78004#issuecomment-575954398
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was particularly nasty because it was not marked as "conflicting" with `libinput`, and would install fine, but prevent touchpad from working on specific setups.
With both `libinput` and `multitouch` enabled on my laptop, for example, I was able to use `gpm`, and `xmonad` if launched with `lightdm`, but not `xmonad` launched with `gdm`.

Thanks for cleaning this up!
