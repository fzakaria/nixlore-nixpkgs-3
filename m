From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option is already decklared
Date: Sun, 29 Sep 2019 21:35:14 +0000
Message-ID: <69913.c536343418@nixpkgs.nixlore.dev>
In-Reply-To: <69913@nixpkgs.nixlore.dev>
References: <69913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69913#issuecomment-536343418
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your module appears to provide the same options we have in nixpkgs causing this collision
* https://github.com/rndd-AK/configs_for_laptop/blob/9d23103c41105d85ae3b836eeb800e08f581fa08/nixos/bashrc.nix

So the error message is true, this option is already declared. Why have you duplicated this?
The module only has options and no config, so using it wouldn't actually do something.

Perhaps you want to replace the bash module completely
* https://nixos.org/nixos/manual/index.html#sec-replace-modules

But that's probably not a good idea and dangerous.
