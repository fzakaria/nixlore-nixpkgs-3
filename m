From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable NixOS service modem-manager
Date: Mon, 04 Jun 2018 15:13:17 +0000
Message-ID: <41055.c394390783@nixpkgs.nixlore.dev>
In-Reply-To: <41055@nixpkgs.nixlore.dev>
References: <41055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41055#issuecomment-394390783
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 

it is defined here https://github.com/NixOS/nixpkgs/blob/db920b5a0ab4b71f5388f9b138e7e15ff4e112f4/nixos/modules/services/networking/networkmanager.nix#L136 and is used by `systemd.packages` here https://github.com/NixOS/nixpkgs/blob/db920b5a0ab4b71f5388f9b138e7e15ff4e112f4/nixos/modules/services/networking/networkmanager.nix#L331

So, `modem-manager` service file comes from `modemmanager` package. It isn't defined as NixOS `systemd.services`, however activation script **should** do the merge of both (like in OP-post example)

https://github.com/NixOS/nixpkgs/blob/db920b5a0ab4b71f5388f9b138e7e15ff4e112f4/nixos/modules/system/boot/systemd-lib.nix#L135-L160
