From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Wed, 22 Jan 2020 07:58:53 +0000
Message-ID: <78090.c577054188@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-577054188
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another issue that I've had to work around and I've seen others mention - this module is still not really able to be included by the end user in a day-to-day usage device - you can't remove the [installation-device profile](https://github.com/NixOS/nixpkgs/blob/00482247e1a649194dc66ac264c5532a3ef9a9a4/nixos/modules/profiles/installation-device.nix) and thus can't remove the nixos user, enable SSH at boot, etc.

cc: @samueldr
