From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk2 themes don't work in KDE unless gtk2 package is installed explicitly
Date: Thu, 26 Sep 2019 11:09:29 +0000
Message-ID: <69455.c535455160@nixpkgs.nixlore.dev>
In-Reply-To: <69455@nixpkgs.nixlore.dev>
References: <69455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69455#issuecomment-535455160
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, what do you see if you do `env | grep PIXBUF`?

My spider senses wonder whether this could be related to https://github.com/NixOS/nixpkgs/pull/68492. As a complete shot in the dark, I wonder if https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/gdk-pixbuf.nix#L42 needs to be changed to be a `sessionVariable`.

cc @worldofpeace
