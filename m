From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node: Init mathjax, threejs
Date: Sat, 05 May 2018 19:18:11 +0000
Message-ID: <39405.c386828539@nixpkgs.nixlore.dev>
In-Reply-To: <39405@nixpkgs.nixlore.dev>
References: <39405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39405#issuecomment-386828539
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all sorry for the slight delay :see_no_evil: 

The change doens't look entirely correct to me as it seems as there's been a downgrade from 1.5.3 to 1.5.1.

In `pkgs/development/node-packages` you simply have to invoke `./generate.sh` in order to regenerate the package set with the changes you've added.

Regarding `base16-builder`: I'm not entirely sure why this breaks for you as the current Hydra builds seem fine (https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.base16-builder.x86_64-linux), however let's regenerate the package set with `generate.sh` and see if this somehow fixes your issue :-)
