From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.3.0
Date: Fri, 26 Oct 2018 15:11:48 +0000
Message-ID: <48714.c433441847@nixpkgs.nixlore.dev>
In-Reply-To: <48714@nixpkgs.nixlore.dev>
References: <48714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433441847
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here is more info:

Specifying `ui_dir` seems to disable the new UI and enable the legacy UI.

We do that here: https://github.com/NixOS/nixpkgs/blob/1a539e87619f5b7703780cf853dc0629ed56ce60/nixos/modules/services/networking/consul.nix#L10

Switching that to `ui = true` enables the new UI and it seems to work as expected out of the box.

[I've asked on the Consul gitter](https://gitter.im/hashicorp-consul/Lobby?at=5bd32dc06e5a401c2dd3dc66) whether this behavoiur is intended, it doesn't seem to be documented.
