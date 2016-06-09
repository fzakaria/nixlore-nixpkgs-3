From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 13:32:48 +0000
Message-ID: <16017.c224895366@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224895366
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm you were right. Looking at the [build logs](http://hydra.nixos.org/build/36742193/nixlog/1#line-41) for `go1.6` the build was actually broken by the way they were vendoring their dependencies. They created an intermediary directory `_nuts` which is what is causing the build to fail. They have since fixed this on master so it should build fine in their next release. Patching it to build on `go-1.6` should be easy enough but why bother since we are going to keep `go-1.5` around for bootstrapping anyway. Plus we can always build it with 1.6 on their next release.

You don't need to run hydra builds. You can simply use `nix-build`. For example:-
`nix-build path/to/nixpkgs/ --option build-use-chroot true -A git-lfs`
