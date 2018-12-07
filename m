From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 4.19
Date: Fri, 07 Dec 2018 11:45:28 +0000
Message-ID: <48828.c445208626@nixpkgs.nixlore.dev>
In-Reply-To: <48828@nixpkgs.nixlore.dev>
References: <48828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48828#issuecomment-445208626
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also have another issue with our tests that seems to have to do with the overlayfs changes in kernel 4.19. After a bisect, I found [this commit](https://github.com/torvalds/linux/commit/a6518f73e60e5044656d1ba587e7463479a9381a) to be the culprit and after reverting said commit plus fixing the arguments of `d_real()`, our `kernel-latest` test succeeds.
