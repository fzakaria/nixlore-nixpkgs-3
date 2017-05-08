From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Mon, 08 May 2017 09:43:00 +0000
Message-ID: <25311.c299821619@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-299821619
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I object given that the race in e6bcff4d53ed3d2b4c65bb55368d69c6488530d2 hasn't been fixed AFAIK. Saying that in the vast majority of cases udev creates the device nodes in time, well, that's the essence of race conditions. IIRC, in my case, the X server failed to start about a third of the time, which is not acceptable.
