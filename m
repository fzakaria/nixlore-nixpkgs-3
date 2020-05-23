From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer leaves dangling gcroot pointers
Date: Sat, 23 May 2020 13:56:57 +0000
Message-ID: <83207.c633058829@nixpkgs.nixlore.dev>
In-Reply-To: <83207@nixpkgs.nixlore.dev>
References: <83207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83207#issuecomment-633058829
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the facts that:
* despite the dangling symlink garbage collection works correctly
* [profiles are handled explicitly in the code](https://github.com/NixOS/nix/blob/master/src/libstore/gc.cc#L320)
I think that symlink should simply be removed, not repointed.

On a related note, there used to be a non-dangling symlink (/nix/var/nix/gcroots/profiles -> /nix/var/nix/profiles) installed by the nix installer as well. I am not sure if it is still being installed, but it is not needed either.
