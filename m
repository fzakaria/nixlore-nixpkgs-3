From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: hardcoded gui settings in unit file
Date: Mon, 05 Nov 2018 21:54:30 +0000
Message-ID: <49805.c436049686@nixpkgs.nixlore.dev>
In-Reply-To: <49805@nixpkgs.nixlore.dev>
References: <49805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49805#issuecomment-436049686
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not hardcoded though, that's just how systemd units work in NixOS.

You shouldn't be editing the XML. You need to be setting the module's `guiAddress`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/syncthing.nix#L158
