From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Browse Network Shares in Thunar
Date: Thu, 31 Aug 2017 19:35:10 +0000
Message-ID: <22064.c326398780@nixpkgs.nixlore.dev>
In-Reply-To: <22064@nixpkgs.nixlore.dev>
References: <22064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22064#issuecomment-326398780
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I look at `gvfs` closures themselves, the difference is ~180 MB; with a whole system it might be much less, I don't know.  I'm certainly not against such options.

BTW, Thunar won't even get rebuilt, as this is all through GIO plugins specified by the nixos module in an environment variable.  Perhaps we should factor this out into a specific "pseudo-service" where you can specify what gvfs plugins you want (and DEs will imply some defaults).
