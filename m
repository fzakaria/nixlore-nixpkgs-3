From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 13:49:27 +0000
Message-ID: <6227.c73411502@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73411502
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/utdemir/handsy/issues/5 is a concrete example that illustrates this kind of failure. The code assumes that `/usr/bin/env` exists and tries to use it for portable program execution. `patchShebang` cannot fix that, because those assumptions are hidden somewhere in the Haskell code.
