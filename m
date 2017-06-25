From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override Wireguard unit?
Date: Sun, 25 Jun 2017 23:56:25 +0000
Message-ID: <26801.c310936981@nixpkgs.nixlore.dev>
In-Reply-To: <26801@nixpkgs.nixlore.dev>
References: <26801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26801#issuecomment-310936981
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is no wireguard interfaces configured, [the module will not generate any unit](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wireguard.nix#L222).

So if you remove all the `networking.wireguard` settings from `configuration.nix`, the wireguard module will do nothing.
