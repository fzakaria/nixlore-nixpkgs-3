From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage does not remove systemd-boot entries
Date: Mon, 10 Dec 2018 15:12:25 +0000
Message-ID: <51834.c445849854@nixpkgs.nixlore.dev>
In-Reply-To: <51834@nixpkgs.nixlore.dev>
References: <51834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51834#issuecomment-445849854
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is because nix-collect-garbage does not know it is on NixOS. `nixos-rebuild switch` will remove the entries. See #3542
