From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan and vulkan-headers are out of sync
Date: Thu, 05 Sep 2019 12:03:18 +0000
Message-ID: <67919.c528331130@nixpkgs.nixlore.dev>
In-Reply-To: <67919@nixpkgs.nixlore.dev>
References: <67919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67919#issuecomment-528331130
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty primeos, cherry picking e540073 worked for me as another person getting this issue from updating nixos-unstable channel. Btw alexameen I did not reproduce your error :confused:

Just to elaborate on primeos' fix for anyone on nixos-unstable who is maybe less experienced with nix but wants to get back to building nixos-unstable asap:
``` shell
# Download patch file for e540073.
$ curl -O https://github.com/NixOS/nixpkgs/commit/e54007370fafe4b0d50ce4f0b5dcfab34e80042d.patch

$ git clone https://github.com/NixOS/nixpkgs-channels
$ cd nixpkgs-channels
$ git am < ../e54007370fafe4b0d50ce4f0b5dcfab34e80042d.patch
$ sudo nixos-rebuild build -I nixpkgs=. # or switch instead of build
```
Which should be good enough until official nixos-unstable channel gets e540073, and then these files/directories can be deleted.

If you have no way to download the patch file (not even browser) but still have git, something like this should work after cloning nixpkgs-channels:
``` shell
$ git remote add main https://github.com/NixOS/nixpkgs
$ git fetch main
$ git cherry-pick -x e540073
# Now build using -I like above.
```
