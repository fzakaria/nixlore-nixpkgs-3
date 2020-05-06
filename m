From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualbox-guest: support VMSVGA graphics adapter
Date: Wed, 06 May 2020 00:02:44 +0000
Message-ID: <86473.c624368436@nixpkgs.nixlore.dev>
In-Reply-To: <86473@nixpkgs.nixlore.dev>
References: <86473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86473#issuecomment-624368436
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp thanks for this, I run into this issue and was looking for a solution.

One question, I noticed that `VBoxClient --vmsvga` when running as root also resizes the screen, while seems like currently what's started is `VBoxClient --vmsvga-x11` which uses xrandr. Is there a benefit of libxrandr over DRM?

I'm also wondering if virtualbox guest addition should install libnotify when that package is installed with x11, when I added this package the error popup shows up, which would help diagnosing problems like this in the future.

Will this be backported in 20.03?
