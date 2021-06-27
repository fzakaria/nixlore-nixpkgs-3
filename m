From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS AMI executes user data on restart
Date: Sun, 27 Jun 2021 01:01:04 +0000
Message-ID: <41826.c869081728@nixpkgs.nixlore.dev>
In-Reply-To: <41826@nixpkgs.nixlore.dev>
References: <41826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41826#issuecomment-869081728
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options does have a doc string (not a useful one), but probably doesn't get pulled in as the AMI is built from https://github.com/NixOS/nixpkgs/blob/b99a500a045e73fcabfb141b33fe0b9021966040/nixos/maintainers/scripts/ec2/amazon-image.nix , which imports another `amazon-image.nix`:

https://github.com/NixOS/nixpkgs/blob/b99a500a045e73fcabfb141b33fe0b9021966040/nixos/maintainers/scripts/ec2/amazon-image.nix#L9

Which imports `amazon-init.nix`:

https://github.com/NixOS/nixpkgs/blob/b99a500a045e73fcabfb141b33fe0b9021966040/nixos/modules/virtualisation/amazon-image.nix#L21

Which declares the service:

https://github.com/NixOS/nixpkgs/blob/b99a500a045e73fcabfb141b33fe0b9021966040/nixos/modules/virtualisation/amazon-init.nix#L59-L86

I suspect that a nix expression is evaluated to generate documentation for options, and that evaluation call probably does not include these extra modules. Perhaps a doc PR is the best we can hope for here?
