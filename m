From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Thu, 11 May 2017 17:15:40 +0000
Message-ID: <24711.c300856540@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-300856540
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Did you try to force-override the set of video drivers to be only `modesetting`, and maybe add BusID of your Intel card?

It looks like the problem happens if your main X tries to access Nvidia, so maybe you can convince it not to do it.

If your boot into intel-only, there are not Nvidia drivers, so X cannot talk to it.
