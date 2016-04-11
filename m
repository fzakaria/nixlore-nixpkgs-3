From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 11 Apr 2016 22:46:20 +0000
Message-ID: <10851.c208597662@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-208597662
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

Not using `self` for the function implies that you will use the building rules coming from the old packages for patching, which is fine.  What matters is essentially the generation of the input of the function, because this one would be the one which matters for making security patches.

Also note that we should not always use `self`.  We should only use `self` for ensuring the each package definition is made out of the last generation.  Using `self` instead of `pkgs` is used to ensure that override are using the compilation rules of the patched packages.  For the build inputs, we actually want to use `pkgs` instead of `self`.  Failing to do so implies that any patched package will cause the recompilation of all dependent packages which is using `self` instead of `pkgs`.
