From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy390: use patches from archlinux
Date: Sun, 26 May 2019 08:47:33 +0000
Message-ID: <62064.c495981210@nixpkgs.nixlore.dev>
In-Reply-To: <62064@nixpkgs.nixlore.dev>
References: <62064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62064#issuecomment-495981210
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar While calling `nixos-rebuild switch`, you can pass a `-I nixpkgs=path/to/checkout` pointing to a checkout of the nixpkgs repo.

You probably want to checkout the `release-19.03` branch and `git cherry-pick c2cd3a94e2f1e42beb3203094e8fd261970c557c`, as this PR is against the master branch (and you probably don't want to switch your system to unstable)
