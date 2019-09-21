From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 04:21:43 +0000
Message-ID: <69182.c533766304@nixpkgs.nixlore.dev>
In-Reply-To: <69182@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#issuecomment-533766304
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actual patch away the main thing with Requires.private
https://bugs.freedesktop.org/show_bug.cgi?id=4738

> I'm filing a bug upstream. It looks like this difference between autotools and meson is not intended. The current autotools build still contains the `Requires.private`.

Thanks, I made a PR also.
It also appears the udev rules are needed by libinput which uses libwacom
* https://github.com/linuxwacom/libwacom/commit/e1de16aca27cbf7ccc86f93051ebf5bc30cec8d9

So I guess those rules can get unconditionally added to the libinput module, or only when the wacom option is turned on.
