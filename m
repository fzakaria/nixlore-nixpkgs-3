From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Mon, 25 Feb 2019 13:08:09 +0000
Message-ID: <56342.c467004569@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-467004569
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I didn't turn it on in the gnome wayland pr as lightdm didn't handle the duplicate `gnome.desktop` sesssion names:
https://github.com/NixOS/nixpkgs/blob/f3a676a88cdde63862a8cf7c232fc4f6e7eddaef/nixos/modules/services/x11/display-managers/lightdm.nix#L48

https://github.com/NixOS/nixpkgs/pull/53843 turns it on (note this pr needs to be updated for pantheon).
