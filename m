From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Wed, 10 Mar 2021 21:38:48 +0000
Message-ID: <68702.c796162928@nixpkgs.nixlore.dev>
In-Reply-To: <68702@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#issuecomment-796162928
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this to master, and started dogfooding the openstack image config with it.

It doesn't work yet, and I'm not sure if/how we're gonna use the upstream-provided systemd units.
I added a lot of comments about how this could work, and a bunch of TODOs of stuff that still needs to be investigated.

Also, there's the `--network-units` parameter, which could drop ephemeral `.network`/`.netdev` files for cloud-provider specific network configuration (like on packet.net).

I'm very much in favour of using something like this over our own, semistable and slightly differing-per-provider metadata server fetcher shellscripts - also, it's less bloated than cloud-init, making it more suitable for minimal images.
