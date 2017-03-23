From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running updatedb on the cli tries to write to /nix/store which is a read-only file system
Date: Thu, 23 Mar 2017 22:35:48 +0000
Message-ID: <24250.c288881382@nixpkgs.nixlore.dev>
In-Reply-To: <24250@nixpkgs.nixlore.dev>
References: <24250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24250#issuecomment-288881382
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the looks of it the derivations is doing a pretty standard build from a Makefile:

https://github.com/NixOS/nixpkgs/blob/067e66a9b324b335723224b74520be10cddf1499/pkgs/tools/misc/findutils/default.nix#L26

I think what this probably means is all the paths are indiscriminately rewritten to `$out` (i.e. in the nix-store). Need to confirm that suspicion, but that also raises the question of what it should write to, because it'll depend on which user is using it.
