From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using OverlayFS for nixos containers
Date: Wed, 03 May 2017 10:25:43 +0000
Message-ID: <21183.c298874398@nixpkgs.nixlore.dev>
In-Reply-To: <21183@nixpkgs.nixlore.dev>
References: <21183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21183#issuecomment-298874398
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One interesting use case would be the deployment of web-based applications such as wordpress, dokuwiki, owncloud, nextcloud, etc. We can package a fixed version of their source and mount them with overlayFS for each instance we want to spawn. That should make upgrade easy, as well as giving a sane default to every containers while not including `php-fpm`, `lighttpd`, database drivers, etc. which are still managed by nix.
