From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Mon, 19 Aug 2019 23:09:44 +0000
Message-ID: <66990.c522787911@nixpkgs.nixlore.dev>
In-Reply-To: <66990@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#issuecomment-522787911
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  would suggest to split it to a VTE module to make it easier to find.

I didn't really like that idea too strongly, as vte is just a terminal widget for GTK.
So it would be a super "for this" module which I'm not fond of.

See https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-491730881
It'd be
* `programs.vte.enable*Integration` (not a program)
* `vte.enable*Integration`

I found `environment.gnome3.enable*Integration` to appear more pleasant, but if you have suggestions I'd be happy to hear them.
