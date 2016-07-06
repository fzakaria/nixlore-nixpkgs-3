From: "thisismiller" <thisismiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: How to install NixOS from linux
Date: Wed, 06 Jul 2016 14:50:51 +0000
Message-ID: <13305.c230796240@nixpkgs.nixlore.dev>
In-Reply-To: <13305@nixpkgs.nixlore.dev>
References: <13305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13305#issuecomment-230796240
X-GitHub-Login: thisismiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one sees the error `unshare: cannot change root filesystem propagation: Invalid argument`, then the recommended solution is to upgrade the kernel of the bootstrapping linux install, and then try again.  If this is infeasible, then one may bypass the unshare call by `env NIXOS_INSTALL_REEXEC=1 nixos-install`, but this disables `nixos-install` from cleaning up after itself, and will only work for one invocation.
