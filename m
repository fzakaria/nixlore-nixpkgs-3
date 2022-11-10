From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Thu, 10 Nov 2022 11:09:55 +0000
Message-ID: <38628.c1310123264@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-1310123264
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got as far as finding out that darlingserver doesn't start with that script because it expects /usr/bin, so updating my shell.nix to a `buildFHSUserEnv` version, the next issue was that darlingserver was trying to mount overlayfs on "lowerdir=/usr/libexec/darling,up" (may be incomplete, this is strace output) which did not exist.
