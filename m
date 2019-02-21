From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton: init at 1.2.1
Date: Thu, 21 Feb 2019 00:09:09 +0000
Message-ID: <56108.c465807280@nixpkgs.nixlore.dev>
In-Reply-To: <56108@nixpkgs.nixlore.dev>
References: <56108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56108#issuecomment-465807280
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a cross build with `nix-build -E "with import ./. { crossSystem.config = \"aarch64-linux\"; }; lepton"`, but I didn't even get the glibc to compile. I now pushed a fix which disables all builds except `x86_64-linux` for now, if builds on other platforms are needed and possible, we can still fix this afterwards.

If you're fine with my patch, I'd wait for ofBorg to complete and mergen then :)
