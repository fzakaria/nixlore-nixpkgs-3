From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 26 Nov 2019 12:08:15 +0000
Message-ID: <71328.c558600261@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#issuecomment-558600261
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding [systemd/systemd#11710](https://github.com/systemd/systemd/pull/11710), I would be very happy to use it if and when it lands, but I wanted something simple and declarative that I could use in my config today. I would also note that since [412f6a9](https://github.com/NixOS/nixpkgs/commit/412f6a967d0d545686e284bfb3fdfe6015eb8bb1) we have modules in master that take network namespace names as arguments, so I think having a nixos native way to create them is beneficial today.

Now that you are raising that I come to question if we should perhaps modify the wireguard module to make use of this instead of it rolling it's own. That would be a much more consistent user experience.

Also we should think about ordering the systemd units accordingly and by changing the wireguard module to make us of this PRs functionality we can even provide an example (and test?) of how to properly interact with it.
