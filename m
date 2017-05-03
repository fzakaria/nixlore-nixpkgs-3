From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen-bridge sets incorrect netmask when using non default values for bridge adress/netmask
Date: Wed, 03 May 2017 06:07:19 +0000
Message-ID: <24588.c298829924@nixpkgs.nixlore.dev>
In-Reply-To: <24588@nixpkgs.nixlore.dev>
References: <24588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24588#issuecomment-298829924
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This link might be helpful: http://anderspapitto.com/posts/2015-11-01-nixos-with-local-nixpkgs-checkout.html
Also the [nix manual section on `NIX_PATH`](http://nixos.org/nix/manual/#sec-common-env).

What you want to do is to get a repo with the right version of `nixpkgs`, and then run `nixos-rebuild -I nixpkgs=/path/to/your/nixpkgs boot`. Using the `-I` option is the same as overriding `NIX_PATH`.
