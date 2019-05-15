From: "RostakaGmfun" <RostakaGmfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Wed, 15 May 2019 15:25:20 +0000
Message-ID: <53844.c492702391@nixpkgs.nixlore.dev>
In-Reply-To: <53844@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#issuecomment-492702391
X-GitHub-Login: RostakaGmfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, it's great you have noticed this. Turns out my `LD_LIBRARY_PATH` contains `/run/opengl-driver/lib:/run/opengl-driver-32/lib` paths, which apparently is an effect of `hardware.opengl.enable = true;` present in my NixOS configuration.

I have added the libGL to library paths, and verified that I am able to run the binary with LD_LIBRARY_PATH set to "".
