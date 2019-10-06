From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: replace nixos-install by nix-env calls
Date: Sun, 06 Oct 2019 13:56:51 +0000
Message-ID: <70027.c538749709@nixpkgs.nixlore.dev>
In-Reply-To: <70027@nixpkgs.nixlore.dev>
References: <70027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70027#issuecomment-538749709
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ova is working again. Also the following tests pass:
* `nixosTests.virtualbox`
* `amazonImage.x86_64-linux` (release.nix)
However, `nixosTests.ec2` and `nixosTests.openstack-image` are still broken (not sure this is related to the change in `nixos-install`). 

EDIT: the ec2 and openstack-image tests were broken even before https://github.com/NixOS/nixpkgs/pull/67232.
