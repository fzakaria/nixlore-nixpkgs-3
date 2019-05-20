From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Mon, 20 May 2019 22:32:48 +0000
Message-ID: <18457.c494173751@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-494173751
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If virtualbox would support libglvnd, this would have fixed it in a nice way.

But unfortunately you're right. Seems adding libglvnd and/or fixing some of the unstable 3d guest support is very much down on Oracles priority list: https://www.virtualbox.org/pipermail/vbox-dev/2017-June/014561.html

We should probably add some documentation on how to load `VBoxOGL.so` manually, but seems using 3d acceleration from a Linux guest currently isn't really advisable…
