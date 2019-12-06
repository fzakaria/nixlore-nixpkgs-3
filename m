From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: panic mkdir build: Build fails on debian when it does not fail on NixOs: sandbox issue?
Date: Fri, 06 Dec 2019 19:20:24 +0000
Message-ID: <75114.c562703603@nixpkgs.nixlore.dev>
In-Reply-To: <75114@nixpkgs.nixlore.dev>
References: <75114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75114#issuecomment-562703603
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after discussing with clever, it seems to be linked with https://github.com/NixOS/nix/issues/3142, the PR is merged, but the changes are not yet into nixpkgs. So I guess I just need to wait, so I'm closing the issue for now. Meanwhile, the temporary fix is to compile with

```
nix-build --option sandbox false
``` 
or to set `sandbox = false` in nix.conf.
