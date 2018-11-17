From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client and nextcloud-client prompt for password despite that the keyring is unlocked
Date: Sat, 17 Nov 2018 17:01:38 +0000
Message-ID: <38266.c439631408@nixpkgs.nixlore.dev>
In-Reply-To: <38266@nixpkgs.nixlore.dev>
References: <38266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38266#issuecomment-439631408
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, `nextcloud-client` on NixOS is somewhat outdated: still version 2.3.3 [on master](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/networking/nextcloud-client/default.nix), while the [latest stable](https://nextcloud.com/install/#install-clients) is 2.5.0.

(I haven't got to properly test the solution with `packageOverrides` yet because I have my home folder shared between Ubuntu and NixOS, and I have `nextcloud-client` on both, and apparently trying to launch the version `2.3.3` on NixOS after using the version `2.5.0` on Ubuntu messes up the configuration.  I believe this is not the issue when I do not use `packageOverrides` though -- the configuration is not getting messed up, but i have to enter the password each time.)
