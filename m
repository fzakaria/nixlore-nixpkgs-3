From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Mon, 21 May 2018 22:37:26 +0000
Message-ID: <40883.c390803794@nixpkgs.nixlore.dev>
In-Reply-To: <40883@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#issuecomment-390803794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK you shouldn't have to mess with the `lib` directory, and you don't necessarily need to implement all the config options that the other commit did.
See [this module](https://github.com/Chiiruno/nixpkgs/blob/2d0e613b086aa024454999d94893130cc223092a/nixos/modules/services/web-servers/meguca.nix) for ideas on the zeronet module, it shouldn't have to get more complex than that.
Make sure to add a user/group id to `nixos/modules/misc/ids.nix` and call your module in `nixos/modules/module-list.nix`.
