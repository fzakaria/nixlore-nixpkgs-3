From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 23 Aug 2016 14:51:38 +0000
Message-ID: <17933.c241757267@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-241757267
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the unit `ExecStart`, it can run only one command unless the unit type is `oneshot`. ([upstream documentation](https://www.freedesktop.org/software/systemd/man/systemd.service.html)) 

`preStart` and `postStart` are a pretty common pattern in NixOS when running multiple commands is needed. (see for example [dhcpd](https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/nixos/modules/services/networking/dhcpd.nix#L127))
