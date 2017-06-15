From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Thu, 15 Jun 2017 16:02:09 +0000
Message-ID: <26546.c308784738@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308784738
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# build the system

    nixos-rebuild -I nixpkgs=../mymodified/nixpkgs/ switch

is the command you can use to build your new webserver. if you want to test on master, then you probably have to rebuild much software but only commits on `master` are valuable, since we always commit to master and not 17.03 (or similar).

to deveop a feature it might be a good idea to use 17.03 as basis (or whatever you are working on, see your nix-channel).

# using nixos-container

if you don't want to 'modify' your host operating system, in case you are working on nixos, you can either go for `VirtualBox` with `nixops` or use `nixos-containers`:

https://lastlog.de/blog/posts/advanced_webservices_on_nixos_revisited.html
